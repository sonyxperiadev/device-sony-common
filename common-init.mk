# Copyright (C) 2014 The Android Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Device init
PRODUCT_PACKAGES += \
    init.sony \
    init.recovery.sony

# Common init services
PRODUCT_PACKAGES += \
    adb_tcp.rc \
    adpl.rc \
    adsprpcd.rc \
    adspstart.rc \
    audiopd.rc \
    cdsprpcd.rc \
    cdspstart.rc \
    cnd.rc \
    cnss-daemon.rc \
    dataqti.rc \
    embmssl_server.rc \
    dpmd.rc \
    ims_rtp_daemon.rc \
    ims-dataservice-daemon.rc \
    imsdaemon.rc \
    mdm_helper.rc \
    mdmmgr.rc \
    mlog_qmi.rc \
    msm_irq.rc \
    mstatdaemon.rc \
    nicmd.rc \
    pd_mapper.rc \
    per-proxy.rc \
    per-service.rc \
    port-bridge.rc \
    qcrilNrd.rc \
    qmipriod.rc \
    qms.rc \
    qrtr.rc \
    qesdk-manager.rc \
    qseecom.rc \
    rmt_storage.rc \
    sct_service.rc \
    sensors.rc \
    shsusrd.rc \
    ta_qmi.rc \
    tftp_server.rc \
    usb.rc \
    vendor.qti.diag.rc \
    vendor.sensors.qesdk.rc

# Common init scripts
PRODUCT_PACKAGES += \
    init.qcom.dspstart.sh \
    init.qcom.ipastart.sh \
    init.qcom.media.sh \
    vendor_modprobe.sh

# modemswitcher
PRODUCT_PACKAGES += \
    vendor.somc.hardware.miscta@1.0-service.rc

# Disable IMS bind mounts until the ODM release
# IMS/CnE bind-mount - Frameworks and permissions
#PRODUCT_PACKAGES += \
#    bindmount-misc.rc

# IMS/CnE bind-mount - APK apps/priv-apps
#ifneq ($(TARGET_USES_ODM_APPS_BINDMOUNT),false)
#PRODUCT_PACKAGES += \
#    bindmount-apps.rc
#endif

# DSP service
ifeq ($(TARGET_USES_DSP_SERVICE),true)
PRODUCT_PACKAGES += \
    vendor.qti.hardware.dsp@1.0-service.rc
endif

# Gatekeeper service
PRODUCT_PACKAGES += \
    android.hardware.gatekeeper-service-qti.rc

# KeyMint service
PRODUCT_PACKAGES += \
    android.hardware.security.keymint-service-qti.rc

# Media Codec2 service
PRODUCT_PACKAGES += \
    vendor.qti.media.c2@1.0-service.rc \
    vendor.qti.media.c2audio@1.0-service.rc

# QSEECom service
PRODUCT_PACKAGES += \
    vendor.qti.hardware.qseecom@1.0-service.rc
