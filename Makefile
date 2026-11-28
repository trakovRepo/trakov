TWEAK_NAME = IconScaler
IconScaler_FILES = Tweak.xm
IconScaler_CFLAGS = -fobjc-arc
IconScaler_FRAMEWORKS = UIKit
include $(THEOS)/makefiles/common.mk
include $(THEOS_MAKE_PATH)/tweak.mk
