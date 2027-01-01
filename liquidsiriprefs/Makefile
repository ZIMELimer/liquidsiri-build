TARGET := iphone:clang:latest:15.0
TARGET_OS_DEPLOYMENT_VERSION := 15.0
ADDITIONAL_CFLAGS := -miphoneos-version-min=15.0
ADDITIONAL_SWIFTFLAGS := -target arm64-apple-ios15.0
ADDITIONAL_LDFLAGS := -miphoneos-version-min=15.0 -Wl,-platform_version,ios,15.0,26.5
ARCHS = arm64

include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = liquidsiriprefs

liquidsiriprefs_FILES = LSPRootListController.m
liquidsiriprefs_FRAMEWORKS = UIKit
liquidsiriprefs_LDFLAGS = $(THEOS_PROJECT_DIR)/liquidsiriprefs/libPreferences.tbd
liquidsiriprefs_INSTALL_PATH = /Library/PreferenceBundles
liquidsiriprefs_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/bundle.mk
