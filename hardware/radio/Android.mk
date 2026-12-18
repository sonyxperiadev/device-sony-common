LOCAL_PATH := $(call my-dir)

include $(SONY_CLEAR_VARS)
LOCAL_MODULE := radio_symlinks
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)

library_names := \
    deviceInfoServiceModuleNr.so \
    libqcrilDataModule.so \
    libqcrilNrCellInfoModule.so \
    libqcrilNrImsModule.so \
    libqcrilNrPbmModule.so \
    libqcrilNrSmsModule.so \
    libqcrilNrSocketModule.so \
    libqcrilNrVoiceModule.so \
    lib-imsqimf.so

SONY_SYMLINKS := $(foreach p,$(library_names), \
    /odm/lib64/$p:$(TARGET_COPY_OUT_VENDOR)/lib64/$p \
) \
    /odm/etc/qcril_database:$(TARGET_COPY_OUT_VENDOR)/etc/qcril_database

include $(SONY_BUILD_SYMLINKS)
