package sonyplugins

import (
	"path/filepath"
	"strings"

	"android/soong/android"
)

func init() {
	android.RegisterModuleType("sony_symlinks", SymlinksFactory)
}

type symlinksProperties struct {
	// "TARGET:LOCATION", both absolute, LOCATION in the module's partition.
	Symlinks []string
}

type symlinks struct {
	android.ModuleBase
	properties symlinksProperties

	output         android.Path
	installedPaths []string
}

func SymlinksFactory() android.Module {
	module := &symlinks{}
	module.AddProperties(&module.properties)
	android.InitAndroidMultiTargetsArchModule(module, android.DeviceSupported, android.MultilibCommon)
	return module
}

func (m *symlinks) GenerateAndroidBuildActions(ctx android.ModuleContext) {
	if len(m.properties.Symlinks) == 0 {
		ctx.PropertyErrorf("symlinks", "no symlinks")
		return
	}
	root := "/" + android.PathForModuleInstall(ctx).Partition() + "/"
	seen := make(map[string]bool)
	for _, s := range m.properties.Symlinks {
		target, location, ok := strings.Cut(s, ":")
		if !ok || target == "" || location == "" {
			ctx.PropertyErrorf("symlinks", "%q: should be TARGET:LOCATION", s)
			continue
		}
		if filepath.Clean(target) != target {
			ctx.PropertyErrorf("symlinks", "%q: the target should be a clean filepath", s)
			continue
		}
		if filepath.Clean(location) != location || !strings.HasPrefix(location, root) {
			ctx.PropertyErrorf("symlinks", "%q: the location should be a clean filepath "+
				"in %s", s, root)
			continue
		}
		if seen[location] {
			ctx.PropertyErrorf("symlinks", "%q: %s is already a symlink", s, location)
			continue
		}
		seen[location] = true
		location = strings.TrimPrefix(location, root)

		installDir := android.PathForModuleInstall(ctx, filepath.Dir(location))
		installed := ctx.InstallAbsoluteSymlink(installDir, filepath.Base(location), target)
		m.installedPaths = append(m.installedPaths, installed.String())
	}

	out := android.PathForModuleOut(ctx, "out.txt")
	android.WriteFileRuleVerbatim(ctx, out, "")
	m.output = out

	moduleInfoJSON := ctx.ModuleInfoJSON()
	moduleInfoJSON.Class = []string{"FAKE"}
	moduleInfoJSON.SystemSharedLibs = []string{"none"}
}

func (m *symlinks) AndroidMkEntries() []android.AndroidMkEntries {
	return []android.AndroidMkEntries{{
		Class:      "FAKE",
		OutputFile: android.OptionalPathForPath(m.output),
		Include:    "$(BUILD_PHONY_PACKAGE)",
		ExtraEntries: []android.AndroidMkExtraEntriesFunc{
			func(ctx android.AndroidMkExtraEntriesContext, entries *android.AndroidMkEntries) {
				entries.AddStrings("LOCAL_SOONG_INSTALL_SYMLINKS", m.installedPaths...)
			},
		},
	}}
}
