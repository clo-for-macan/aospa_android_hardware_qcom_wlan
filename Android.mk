# TODO:  Find a better way to separate build configs for ADP vs non-ADP devices
QCOM_WLAN_ROOT := $(call my-dir)

ifeq ($(filter -hardware/qcom/wlan,$(PRODUCT_SOURCE_ROOT_DIRS)),)
ifneq ($(BOARD_IS_AUTOMOTIVE),true)
include $(call all-subdir-makefiles)
endif
endif
