TARGET := iphone:clang:latest:15.0
TARGET_OS_DEPLOYMENT_VERSION := 15.0
ADDITIONAL_CFLAGS := -miphoneos-version-min=15.0
ADDITIONAL_SWIFTFLAGS := -target arm64-apple-ios15.0
ADDITIONAL_LDFLAGS := -miphoneos-version-min=15.0 -Wl,-platform_version,ios,15.0,26.5
ARCHS = arm64

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = LiquidSiri

LiquidSiri_FILES = Tweak.x SwiftUIWave/Models/SiriWave.swift SwiftUIWave/Views/SupportLine.swift SwiftUIWave/Views/WaveView.swift SwiftUIWave/Views/SiriWaveView.swift SwiftUIWave/Views/SiriMetalView.swift SwiftUIWave/WaveManager.swift Shared/LGSharedSupport.m Shared/LGLiveBackdropView.m Shared/LGHookSupport.m Shared/LGBannerCaptureSupport.m Shared/LGMetalShaderSource.m Shared/LGGlassRenderer.m Shared/LGBackButtonSupport.m Runtime/LGLiquidGlassRuntime.m Runtime/LGSnapshotCaptureSupport.m
LiquidSiri_SWIFTFLAGS = -swift-version 5
LiquidSiri_CFLAGS = -fobjc-arc -Wno-deprecated-declarations -Wno-unused-variable -Wno-unused-function
LiquidSiri_FRAMEWORKS = UIKit Foundation SwiftUI AVFoundation Accelerate AudioToolbox MetalKit CoreMotion QuartzCore

include $(THEOS_MAKE_PATH)/tweak.mk
SUBPROJECTS += liquidsiriprefs
include $(THEOS_MAKE_PATH)/aggregate.mk

after-stage::
	@echo "跳过离线 Metal 编译：本项目的玻璃与声波着色器均在运行时由字符串源码编译"
