#!/usr/bin/env bash
# Reproducibly extract and repack self-contained MTK ImsService.apk from stock super.img.
# Usage: ./extract-ims.sh /path/to/stock/super.img
set -euo pipefail

SUPER="${1:?Usage: $0 /path/to/stock/super.img}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_APK="${SCRIPT_DIR}/proprietary/system_ext/priv-app/MtkImsService/ImsService.apk"

# Compute exact system_ext_a byte offset via lpdump
OFFSET_SECTORS=$(lpdump "$SUPER" | awk '/: system_ext_a /{print $2; exit}')
if [[ -z "${OFFSET_SECTORS}" ]]; then
    echo "ERROR: could not find system_ext_a offset in $SUPER" >&2
    exit 1
fi
OFFSET_BYTES=$((OFFSET_SECTORS * 512))

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

dump.erofs --offset="$OFFSET_BYTES" --cat --path=/priv-app/ImsService/ImsService.apk "$SUPER" > "$TMP/ImsService.apk"
dump.erofs --offset="$OFFSET_BYTES" --cat --path=/framework/mediatek-ims-base.jar "$SUPER" > "$TMP/mediatek-ims-base.jar"
dump.erofs --offset="$OFFSET_BYTES" --cat --path=/framework/mediatek-common.jar "$SUPER" > "$TMP/mediatek-common.jar"

mkdir -p "$(dirname "$OUT_APK")"
python3 - "$TMP" "$OUT_APK" <<'PY'
import os, sys, zipfile

tmp, out_apk = sys.argv[1], sys.argv[2]

def is_v1_sig(name: str) -> bool:
    up = name.upper()
    if up == "META-INF/MANIFEST.MF":
        return True
    if up.startswith("META-INF/") and "/" not in up[9:]:
        return up.endswith((".SF", ".RSA", ".DSA", ".EC"))
    return False

with zipfile.ZipFile(os.path.join(tmp, "ImsService.apk"), "r") as zin, \
     zipfile.ZipFile(os.path.join(tmp, "mediatek-ims-base.jar"), "r") as zims, \
     zipfile.ZipFile(os.path.join(tmp, "mediatek-common.jar"), "r") as zcom, \
     zipfile.ZipFile(out_apk, "w") as zout:
    for info in zin.infolist():
        if is_v1_sig(info.filename):
            continue
        data = zin.read(info.filename)
        ni = zipfile.ZipInfo(info.filename, date_time=info.date_time)
        ni.external_attr = info.external_attr
        ni.create_system = info.create_system
        ni.compress_type = (
            zipfile.ZIP_STORED
            if info.filename in ("classes.dex", "resources.arsc") or info.compress_type == zipfile.ZIP_STORED
            else info.compress_type
        )
        zout.writestr(ni, data)

    for idx, zj in ((2, zims), (3, zcom)):
        ni = zipfile.ZipInfo(f"classes{idx}.dex", date_time=(2009, 1, 1, 0, 0, 0))
        ni.compress_type = zipfile.ZIP_STORED
        zout.writestr(ni, zj.read("classes.dex"))
PY

echo "Repacked $OUT_APK successfully."
