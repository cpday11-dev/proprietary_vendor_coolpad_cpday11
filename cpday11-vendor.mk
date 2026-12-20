#
# SPDX-FileCopyrightText: 2026 cpday11-dev
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_SOONG_NAMESPACES += \
    vendor/coolpad/cpday11

PRODUCT_PACKAGES += \
    MtkImsService

# MTK Recovery / fastbootd HALs and vendor/odm contexts for vendor_boot ramdisk
PRODUCT_COPY_FILES += \
    vendor/coolpad/cpday11/proprietary/vendor_ramdisk/odm_file_contexts:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/odm_file_contexts \
    vendor/coolpad/cpday11/proprietary/vendor_ramdisk/odm_property_contexts:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/odm_property_contexts \
    vendor/coolpad/cpday11/proprietary/vendor_ramdisk/vendor_file_contexts:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor_file_contexts \
    vendor/coolpad/cpday11/proprietary/vendor_ramdisk/vendor_property_contexts:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor_property_contexts \
    vendor/coolpad/cpday11/proprietary/vendor_ramdisk/vendor_service_contexts:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor_service_contexts \
    vendor/coolpad/cpday11/proprietary/vendor_ramdisk/system/bin/hw/android.hardware.boot-service.mtk_recovery:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/system/bin/hw/android.hardware.boot-service.mtk_recovery \
    vendor/coolpad/cpday11/proprietary/vendor_ramdisk/system/bin/mtk_plpath_utils:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/system/bin/mtk_plpath_utils \
    vendor/coolpad/cpday11/proprietary/vendor_ramdisk/system/etc/init/android.hardware.boot-service.mtk_recovery.rc:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/system/etc/init/android.hardware.boot-service.mtk_recovery.rc \
    vendor/coolpad/cpday11/proprietary/vendor_ramdisk/system/etc/init/mtk-plpath-utils.rc:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/system/etc/init/mtk-plpath-utils.rc \
    vendor/coolpad/cpday11/proprietary/vendor_ramdisk/system/etc/vintf/manifest/android.hardware.boot-service.mtk.xml:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/system/etc/vintf/manifest/android.hardware.boot-service.mtk.xml \
    vendor/coolpad/cpday11/proprietary/vendor_ramdisk/system/lib64/hw/android.hardware.fastboot@1.0-impl-mtk.so:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/system/lib64/hw/android.hardware.fastboot@1.0-impl-mtk.so \
    vendor/coolpad/cpday11/proprietary/vendor_ramdisk/system/lib64/libmtk_bsg.so:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/system/lib64/libmtk_bsg.so
