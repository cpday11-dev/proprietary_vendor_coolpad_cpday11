# proprietary_vendor_coolpad_cpday11

ROM-agnostic proprietary MTK IMS package for **Coolpad CPDAY11** (`MT6789`, Android 16/17).

## Contents
- `proprietary/system_ext/priv-app/MtkImsService/ImsService.apk` — Self-contained repack of Coolpad stock `BP2A.250605.031.A3` `ImsService.apk` (`classes.dex`) plus its only two JAR dependencies: `mediatek-ims-base.jar` (`classes2.dex`) and `mediatek-common.jar` (`classes3.dex`). Zero `BOOTCLASSPATH` pollution.
- `certificate: "platform"` is required because `com.mediatek.ims` declares `android:sharedUserId="android.uid.phone"`.
- Re-extract cleanly from stock `super.img` using `./extract-ims.sh /path/to/stock/super.img`.

> Note: `vendor`, `vendor_dlkm`, and `odm_dlkm` partitions are flashed directly from stock firmware (see `android_device_coolpad_cpday11/scripts/pack_images.sh`).
