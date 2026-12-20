#
# SPDX-FileCopyrightText: 2026 cpday11-dev
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),cpday11)

CPDAY11_VENDOR_IMG_PARTS := $(sort $(wildcard $(LOCAL_PATH)/prebuilt/vendor.img.part_*))
CPDAY11_VENDOR_IMG_SHA256 := $(LOCAL_PATH)/prebuilt/vendor.img.sha256

$(BOARD_PREBUILT_VENDORIMAGE): $(CPDAY11_VENDOR_IMG_PARTS) $(CPDAY11_VENDOR_IMG_SHA256)
	@echo "Reassembling prebuilt vendor.img..."
	@mkdir -p $(dir $@)
	cat $(CPDAY11_VENDOR_IMG_PARTS) > $@.tmp
	@expected=$$(awk '{print $$1}' $(CPDAY11_VENDOR_IMG_SHA256)); \
	actual=$$(sha256sum $@.tmp | awk '{print $$1}'); \
	if [ "$$expected" != "$$actual" ]; then \
		echo "ERROR: prebuilt vendor.img SHA-256 mismatch (expected $$expected, got $$actual)" >&2; \
		rm -f $@.tmp; \
		exit 1; \
	fi
	mv $@.tmp $@

endif
