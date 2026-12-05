-- liquid-glass: glass behind translucent windows, from hyprland-tiny-liquid-glass.
--
-- Everything here depends on the plugin, so it is skipped when no build is
-- found: those windows then keep Hyprland's blur and border. The packaged
-- plugin wins over a local build.
--
-- Hyprland identifies plugins by path, so the first path found is the only
-- one loaded.
local liquid_glass_paths = {
	"/usr/lib64/hyprland/liquid-glass.so",
	"/var/home/celeste/Documents/Development/CelesteLove/hyprland-tiny-liquid-glass/build/liquid-glass.so",
}

local liquid_glass
for _, path in ipairs(liquid_glass_paths) do
	local file = io.open(path, "r")
	if file then
		file:close()
		liquid_glass = path
		break
	end
end

if liquid_glass then
	-- Windows with translucent backgrounds: kitty and Zed (with a transparent
	-- theme). The plugin and the window rule below must match the same class.
	local glass_class = "^(kitty|dev\\.zed\\.Zed)$"

	hl.plugin.load(liquid_glass)

	hl.config({
		plugin = {
			liquid_glass = {
				match_class = glass_class,
				-- A light blur keeps the middle see-through, so the glass
				-- reads as glass and not frost.
				blur_size = 2,
				blur_passes = 1,
				-- A wide, thick rim makes the lensing at the edges visible.
				bezel_width = 80,
				bezel_profile = 4,
				thickness = 130,
				dispersion = 0.1,
				saturation = 1.5,
				tint = "rgba(ffffff1a)",
				rim_strength = 0.7,
				rim_width = 2,
				fresnel = 0.5,
				ior = 1.6,
				-- Caelestia draws its border, bar and panels on one layer;
				-- the glass follows wherever that layer is opaque enough.
				-- The threshold should stay below Caelestia's
				-- transparency.base, or the glass disappears.
				layer_namespace = "^caelestia-drawers$",
				layer_alpha_threshold = 0.2,
				layer_bezel_width = 14,
				layer_thickness = 40,
			},
		},
	})

	-- The glass replaces Hyprland's blur and border on these windows.
	hl.window_rule({
		name = "liquid-glass",
		match = { class = glass_class },
		no_blur = true,
		border_size = 0,
	})
end
