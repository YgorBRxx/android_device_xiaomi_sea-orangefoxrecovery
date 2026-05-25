#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/sea

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)

# Inherit from TWRP common settings
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from sea device
$(call inherit-product, $(DEVICE_PATH)/device.mk)

# Inherit any OrangeFox-specific settings
$(call inherit-product-if-exists, $(DEVICE_PATH)/fox_sea.mk)

PRODUCT_DEVICE := sea
PRODUCT_NAME := twrp_sea
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := Redmi Note 12s
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi