TARGET := iphone:clang:16.5:15.0
TARGET_OS_DEPLOYMENT_VERSION := 15.0
ARCHS = arm64

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = LiquidSiri

LiquidSiri_FILES = Tweak.x SwiftUIWave/Models/SiriWave.swift SwiftUIWave/Views/SupportLine.swift SwiftUIWave/Views/WaveView.swift SwiftUIWave/Views/SiriWaveView.swift SwiftUIWave/Views/SiriMetalView.swift SwiftUIWave/WaveManager.swift Shared/LGSharedSupport.m Shared/LGLiveBackdropView.m Shared/LGHookSupport.m Shared/LGBannerCaptureSupport.m Shared/LGMetalShaderSource.m Shared/LGGlassRenderer.m Shared/LGBackButtonSupport.m Runtime/LGLiquidGlassRuntime.m Runtime/LGSnapshotCaptureSupport.m
LiquidSiri_SWIFTFLAGS = -swift-version 5
LiquidSiri_CFLAGS = -fobjc-arc -Wno-deprecated-declarations -Wno-unused-variable -Wno-unused-function
LiquidSiri_FRAMEWORKS = UIKit Foundation SwiftUI AVFoundation Accelerate AudioToolbox MetalKit CoreMotion QuartzCore
LiquidSiri_LDFLAGS = -miphoneos-version-min=15.0

include $(THEOS_MAKE_PATH)/tweak.mk
SUBPROJECTS += liquidsiriprefs
include $(THEOS_MAKE_PATH)/aggregate.mk

after-stage::
	@echo "着色器运行时源码编译，跳过离线 metal"
