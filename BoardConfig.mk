#
# Copyright (C) 2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

PUDDING_MIUICAMERA_PATH := device/xiaomi/pudding-miuicamera

# Properties
TARGET_SYSTEM_PROP += $(PUDDING_MIUICAMERA_PATH)/system.prop
TARGET_VENDOR_PROP += $(PUDDING_MIUICAMERA_PATH)/vendor.prop

# Sepolicy
BOARD_VENDOR_SEPOLICY_DIRS += $(PUDDING_MIUICAMERA_PATH)/sepolicy/vendor
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += $(PUDDING_MIUICAMERA_PATH)/sepolicy/public
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(PUDDING_MIUICAMERA_PATH)/sepolicy/private
