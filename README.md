# proprietary_vendor_coolpad_cpday11 (`android-17`)

ROM-agnostic proprietary vendor repository for **Coolpad CPDAY11 (`MT6789`)**, shared across PixelOS, LineageOS, and AOSP builds.

## Contents
- `proprietary/system_ext/priv-app/MtkImsService/ImsService.apk`: Self-contained stock MTK `ImsService` (`VoLTE` / `VoWiFi`, signed with platform certificate).
- `proprietary/vendor_ramdisk/`: Stock MTK Recovery/fastbootd HAL binaries (`android.hardware.boot-service.mtk_recovery`, `mtk_plpath_utils`, `android.hardware.fastboot@1.0-impl-mtk.so`, `libmtk_bsg.so`), init/vintf manifests, and `vendor`/`odm` SELinux contexts.
- `prebuilt/selinux/`: Stock Android 16 (`202504`) `vendor_sepolicy.cil`, `plat_pub_versioned.cil`, and contexts exported as Soong `filegroup` modules for build-time Recovery SELinux merging.
- `prebuilt/vendor_dlkm.img` (`14 MiB`) & `prebuilt/odm_dlkm.img` (`340 KiB`): Frozen stock Treble kernel module partitions (`KMI_GENERATION=6`).
- `prebuilt/vendor.img.part_aa`..`af` + `vendor.img.sha256`: Frozen stock Android 16 (`BP2A.250605.031.A3`) `vendor.img` split into ≤75 MiB chunks (zero Git LFS). Reassembled and SHA-256 verified automatically by `Android.mk` during build.

## Re-extracting MTK IMS Service
```bash
./extract-ims.sh /path/to/stock/system_ext.img
```
