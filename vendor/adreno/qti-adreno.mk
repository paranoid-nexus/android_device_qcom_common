#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

ifeq ($(call is-board-platform-in-list,$(UM_6_1_FAMILY)),true)
  TARGET_ADRENO_DIR ?= u
else ifeq ($(call is-board-platform-in-list,$(UM_5_15_FAMILY)),true)
  TARGET_ADRENO_DIR ?= t
else ifeq ($(call is-board-platform-in-list,$(UM_5_10_FAMILY)),true)
  TARGET_ADRENO_DIR ?= s
else ifeq ($(call is-board-platform-in-list,$(UM_4_14_FAMILY) $(UM_4_19_FAMILY) $(UM_5_4_FAMILY)),true)
  TARGET_ADRENO_DIR ?= r
else ifeq ($(call is-board-platform-in-list,$(UM_3_18_FAMILY) $(UM_4_4_FAMILY) msm8953),true)
  TARGET_ADRENO_DIR ?= l
else
  $(error "Adreno component is enabled, but there is not a directory available for your platform.")
endif

# Permissions
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.opengles.aep.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.opengles.aep.xml \
    frameworks/native/data/etc/android.hardware.vulkan.level-1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.level-1.xml \
    frameworks/native/data/etc/android.hardware.vulkan.version-1_1.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.version-1_1.xml \
    frameworks/native/data/etc/android.hardware.vulkan.compute-0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.vulkan.compute-0.xml

# Properties
PRODUCT_VENDOR_PROPERTIES += \
    ro.hardware.egl=adreno \
    ro.hardware.vulkan=adreno \
    ro.opengles.version=196610

ifeq ($(TARGET_ADRENO_DIR),r)
PRODUCT_VENDOR_PROPERTIES += \
    graphics.gpu.profiler.support=true
endif

# Get non-open-source specific aspects.
$(call inherit-product-if-exists, device/qcom/common/vendor/adreno/$(TARGET_ADRENO_DIR)/qti-adreno.mk)
$(call inherit-product-if-exists, vendor/qcom/common/vendor/adreno/$(TARGET_ADRENO_DIR)/adreno-vendor.mk)
