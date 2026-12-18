# Display
PRODUCT_PACKAGES += \
    mapper.qti \
    vendor.qti.hardware.display.allocator-service \
    vendor.qti.hardware.display.composer-service \
    vendor.qti.hardware.display.demura-service \
    vendor.qti.hardware.display.snapalloc-impl

# Linked by Adreno/EGL blobs for fallback if 3.0 doesn't exist
PRODUCT_PACKAGES += \
    vendor.qti.hardware.display.mapper@2.0.vendor

# RIL
# Interface library needed by odm blobs:
PRODUCT_PACKAGES += \
    android.hardware.radio-V1-ndk.vendor \
    android.hardware.radio-V3-ndk.vendor \
    android.hardware.radio.config-V3-ndk.vendor \
    android.hardware.radio.data-V3-ndk.vendor \
    android.hardware.radio.messaging-V3-ndk.vendor \
    android.hardware.radio.modem-V3-ndk.vendor \
    android.hardware.radio.network-V3-ndk.vendor \
    android.hardware.radio.sap-V1-ndk.vendor \
    android.hardware.radio.sim-V3-ndk.vendor \
    android.hardware.radio.voice-V3-ndk.vendor

# Connectivity Engine (CnE) dependency
PRODUCT_PACKAGES += \
    android.hardware.wifi.hostapd-V2-ndk.vendor \
    android.hardware.wifi.supplicant-V3-ndk.vendor

# Network Interface Configuration Manager (NICM) dependency
PRODUCT_PACKAGES += \
    android.system.net.netd-V1-ndk.vendor

# Secure Element
PRODUCT_PACKAGES += \
    android.hardware.secure_element-service.nxp \
    android.hardware.secure_element@1.2.vendor

# Audioreach
PRODUCT_PACKAGES += \
    audiohalservice.qti

# External Camera
# TODO: Enable this once external_camera_config.xml is provided.
# The config contains the IDs of internal video devices to be ignored,
# so it will most likely need to be included in each device tree,
# since the IDs differ between devices.
#PRODUCT_PACKAGES += \
#    android.hardware.camera.provider-V1-external-service

# QTI Camera
PRODUCT_PACKAGES += \
    android.hardware.camera.device@3.7.vendor \
    android.hardware.camera.metadata@3.6.vendor \
    android.hardware.camera.provider@2.7.vendor

# Sensorservice
PRODUCT_PACKAGES += \
    android.frameworks.sensorservice@1.0.vendor

# Wi-Fi
PRODUCT_PACKAGES += \
    android.hardware.wifi-service \
    android.hardware.wifi.hostapd@1.0.vendor

# NFC packages
PRODUCT_PACKAGES += \
    android.hardware.nfc-service.nxp

# GNSS
PRODUCT_PACKAGES += \
    android.hardware.gnss-aidl-service-qti

# Health
PRODUCT_PACKAGES += \
    android.hardware.health-service.sony

# Vibrator
PRODUCT_PACKAGES += \
    vendor.qti.hardware.vibrator.service

# Fingerprint
PRODUCT_PACKAGES += \
    fingerprint-service.sony

# Gatekeeper dependencies
PRODUCT_PACKAGES += \
    android.hardware.gatekeeper-V1-ndk.vendor \
    android.hardware.security.keymint-V3-ndk.vendor

# KeyMint (v1-3) dependencies
# TODO: Revisit when ODM ready
PRODUCT_PACKAGES += \
    android.hardware.keymaster@4.1.vendor \
    android.hardware.security.keymint-V1-ndk_platform.vendor \
    android.hardware.security.keymint-V2-ndk.vendor \
    android.hardware.security.rkp-V3-ndk_platform.vendor \
    android.hardware.security.sharedsecret-V1-ndk_platform.vendor \
    android.hardware.security.sharedsecret-V1-ndk.vendor \
    libkeymaster_messages.vendor

# SPU
PRODUCT_PACKAGES += \
    android.hardware.authsecret@1.0.vendor

# DRM
PRODUCT_PACKAGES += \
    android.hardware.drm@1.0-impl \
    android.hardware.drm@1.0-service-lazy \
    android.hardware.drm@1.3-service-lazy.clearkey

# Usb HAL
PRODUCT_PACKAGES += \
    android.hardware.usb-service.qti \
    android.hardware.usb.gadget-service.qti

# Thermal HAL
PRODUCT_PACKAGES += \
    android.hardware.thermal@2.0.vendor

# Power
PRODUCT_PACKAGES += \
    android.hardware.power-service

# Sensors
PRODUCT_PACKAGES += \
    android.hardware.sensors-service.multihal

# Boot control
PRODUCT_PACKAGES += \
    android.hardware.boot-service.qti \
    android.hardware.boot-service.qti.recovery
