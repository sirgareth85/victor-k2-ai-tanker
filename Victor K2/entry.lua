-- Handley Page Victor K2 - AI tanker for DCS World
-- Install: copy the "Victor K2" folder to Saved Games\DCS\Mods\tech\

declare_plugin("Victor K2 AI Tanker", {
	installed      = true,
	dirName        = current_mod_path,
	displayName    = _("Handley Page Victor K2 (AI)"),
	shortName      = "Victor K2",
	fileMenuName   = _("Victor K2"),
	version        = "1.1.0",
	state          = "installed",
	developerName  = "sirgareth85",
	info           = _("AI-only Handley Page Victor K2 two-point (wing pods) probe-and-drogue tanker, with the real hose or ED's long hose."),
})

mount_vfs_model_path   (current_mod_path .. "/Shapes")
mount_vfs_texture_path (current_mod_path .. "/Textures")
mount_vfs_liveries_path(current_mod_path .. "/Liveries")

dofile(current_mod_path .. "/Database/Victor_K2.lua")

plugin_done()
