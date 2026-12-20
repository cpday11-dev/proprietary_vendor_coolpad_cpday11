#
# SPDX-FileCopyrightText: 2026 cpday11-dev
# SPDX-License-Identifier: Apache-2.0
#
# Prebuilt frozen Treble vendor partitions from stock Android 16 (BP2A.250605.031.A3).
# vendor.img is split into 75 MiB chunks in git (zero LFS) and reassembled by Android.mk.

BOARD_PREBUILT_VENDORIMAGE := $(PRODUCT_OUT)/obj/PREBUILT_VENDOR/vendor.img
BOARD_PREBUILT_VENDOR_DLKMIMAGE := vendor/coolpad/cpday11/prebuilt/vendor_dlkm.img
BOARD_PREBUILT_ODM_DLKMIMAGE := vendor/coolpad/cpday11/prebuilt/odm_dlkm.img
