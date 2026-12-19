PRODUCT_PACKAGES += CherylRazerCamera CherylDaxUI CheryldaxService cheryl_vendor.dolby.hardware.dms@1.0 cheryl_vendor.dolby.hardware.dms@1.0-impl cheryl_libdlbdsservice cheryl_libdapparamstorage cheryl_libswdap cheryl_vendor.dolby.hardware.dms@1.0-service
PRODUCT_COPY_FILES += device/razer/cheryl/local-oem/blobs/vendor/etc/dolby/dax-default.xml:vendor/etc/dolby/dax-default.xml
PRODUCT_COPY_FILES += device/razer/cheryl/local-oem/blobs/vendor/etc/init/vendor.dolby.hardware.dms@1.0-service.rc:vendor/etc/init/vendor.dolby.hardware.dms@1.0-service.rc
PRODUCT_COPY_FILES += device/razer/cheryl/local-oem/blobs/system/system/etc/permissions/com.dolby.daxservice.xml:system/etc/permissions/com.dolby.daxservice.xml

PRODUCT_COPY_FILES += device/razer/cheryl/local-oem/cheryl-dax-compat.xml:system/etc/sysconfig/cheryl-dax-compat.xml

PRODUCT_COPY_FILES += device/razer/cheryl/local-oem/default-permissions-cheryl-camera.xml:system/etc/default-permissions/default-permissions-cheryl-camera.xml
