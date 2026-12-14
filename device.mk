#
# Samsung Galaxy A31 (SM-A315F)
# LineageOS 19.1 / Android 12L
#

DEVICE_PATH := device/samsung/a31

# ---------------------------------------------------------
# Display
# ---------------------------------------------------------

PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=420

# ---------------------------------------------------------
# Fstab + Ramdisk
# ---------------------------------------------------------

PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/rootdir/etc/fstab.mt6768:$(TARGET_COPY_OUT_RAMDISK)/first_stage_ramdisk/fstab.mt6768 \
    $(DEVICE_PATH)/rootdir/etc/fstab.mt6768:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.mt6768 \
    $(DEVICE_PATH)/rootdir/etc/init.mt6768.rc:$(TARGET_COPY_OUT_RAMDISK)/first_stage_ramdisk/init.mt6768.rc \
    $(DEVICE_PATH)/rootdir/etc/init.a31.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.a31.rc \
    $(DEVICE_PATH)/rootdir/etc/ueventd.mt6768.rc:$(TARGET_COPY_OUT_VENDOR)/etc/ueventd.mt6768.rc

# ---------------------------------------------------------
# Overlay
# ---------------------------------------------------------

ifneq ($(wildcard $(DEVICE_PATH)/overlay),)
DEVICE_PACKAGE_OVERLAYS += \
    $(DEVICE_PATH)/overlay
endif

# ---------------------------------------------------------
# Vendor
# ---------------------------------------------------------

$(call inherit-product, vendor/samsung/a31/a31-vendor.mk)

# Galaxy A31 init configuration
