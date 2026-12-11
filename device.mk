#
# Copyright (C) 2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

PUDDING_MIUICAMERA_PATH := device/xiaomi/pudding-miuicamera

$(call inherit-product, $(PUDDING_MIUICAMERA_PATH)/prebuilts/pudding-miuicamera-vendor.mk)

# Camera icon overlay
PRODUCT_PACKAGES += \
    MiuiCameraIconOverlayPudding

# Hypsys_system
PRODUCT_PACKAGES += \
    vendor.xiaomi.hardware.misys-service

# Watermark region
PRODUCT_COPY_FILES += \
    $(PUDDING_MIUICAMERA_PATH)/configs/init.miuicamera.rc:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/init/init.miuicamera.rc

# Public libraries
PRODUCT_COPY_FILES += \
    $(PUDDING_MIUICAMERA_PATH)/configs/public.libraries-xiaomi.txt:$(TARGET_COPY_OUT_SYSTEM)/etc/public.libraries-xiaomi.txt

# Priv-app permission
PRODUCT_COPY_FILES += \
    $(PUDDING_MIUICAMERA_PATH)/configs/privapp-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-miuicamera.xml

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(PUDDING_MIUICAMERA_PATH)

# Sysconfig
PRODUCT_COPY_FILES += \
    $(PUDDING_MIUICAMERA_PATH)/configs/miuicamera-hiddenapi-package-allowlist.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sysconfig/miuicamera-hiddenapi-package-allowlist.xml
