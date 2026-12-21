package sonyplugins

import (
	"android/soong/android"
	"android/soong/etc"
)

func init() {
	android.RegisterModuleType("sony_prebuilt", PrebuiltFactory)
}

type sonyPrebuilt struct {
	etc.PrebuiltEtc
}

// Install in the root of the ramdisks and recovery, not in their system/.
func (m *sonyPrebuilt) InstallInRoot() bool {
	return m.InRamdisk() || m.InVendorRamdisk() || m.InDebugRamdisk() || m.InRecovery()
}

// sony_prebuilt installs src in <partition>/<relative_install_path>/<filename>.
func PrebuiltFactory() android.Module {
	module := &sonyPrebuilt{}
	etc.InitPrebuiltEtcModule(&module.PrebuiltEtc, ".")
	android.InitAndroidArchModule(module, android.DeviceSupported, android.MultilibCommon)
	android.InitDefaultableModule(module)
	return module
}
