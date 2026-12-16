hl.window_rule({
	name = "maximize-ignore",
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({
	name = "xwayland-drag-fix",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

hl.window_rule({
	name = "xdg-desktop-portal-gtk",
	match = { class = "xdg-desktop-portal-gtk" },
	float = false,
})

hl.window_rule({
	name = "wezterm-window-rule",
	match = { class = "org.wezfurlong.wezterm" },
	opacity = "1",
})

hl.window_rule({
	name = "easyeffects-window-rule",
	match = { class = "com.github.wwmm.easyeffects" },
	workspace = "special:magic silent",
})

hl.window_rule({
	name = "boatswain-window-rule",
	match = { class = "com.feaneron.Boatswain" },
	workspace = "special:magic silent",
})

hl.window_rule({
	name = "trivalent-workspace-rule",
	match = { class = "trivalent" },
	workspace = "1 silent",
})

hl.window_rule({
	name = "zed-workspace-rule",
	match = { class = "dev.zed.Zed" },
	workspace = "3 silent",
})

hl.window_rule({
	name = "kite-workspace-rule",
	match = { class = "kite" },
	workspace = "2 silent",
})

hl.window_rule({
	name = "kitty-wtf-workspace-rule",
	match = { class = "kitty-wtf" },
	workspace = "2 silent",
})

hl.window_rule({
	name = "apple-music-workspace-rule",
	match = { class = "chrome-blgdilankhbcpipclgpdndahbehalgkh-Default" },
	workspace = "4 silent",
})

hl.window_rule({
	name = "lyra-workspace-rule",
	match = { class = "(lyra|io\\.github\\.vekhyat\\.Lyra)" },
	workspace = "4 silent",
})

hl.window_rule({
	name = "lsw-apple-music-workspace-rule",
	match = { class = "(lsw-app-502b30627bc022cb|lsw-guest.appleinc-applemusicwin-.*)" },
	workspace = "4 silent",
	float = true,
	move = "80 30",
	size = "1810 1020",
})

hl.window_rule({
	name = "discord-workspace-rule",
	match = { class = "discord" },
	workspace = "11 silent",
})

hl.window_rule({
	name = "webcord-window-rule",
	match = { class = "WebCord" },
	workspace = "11 silent",
})

hl.window_rule({
	name = "vesktop-window-rule",
	match = { class = "vesktop" },
	workspace = "11 silent",
})

hl.window_rule({
	name = "whatsapp-workspace-rule",
	match = { class = "chrome-hnpfjngllnobngcgfapefoaidbinmjnm-Default" },
	workspace = "12 silent",
})

hl.window_rule({
	name = "signal-workspace-rule",
	match = { class = "org.signal.Signal" },
	workspace = "13 silent",
})

hl.window_rule({
	name = "fullscreen-rule-1",
	match = { fullscreen = 1 },
	immediate = true,
})

hl.window_rule({
	name = "fullscreen-rule-2",
	match = { fullscreen = 2 },
	immediate = true,
})

hl.window_rule({
	name = "floating-rule-1",
	match = { class = "floating" },
	float = true,
})

hl.window_rule({
	name = "floating-rule-2",
	match = { class = "it.mijorus.smile" },
	float = true,
})

hl.layer_rule({
	name = "caelestia-no-anim",
	match = { namespace = "caelestia-(launcher|osd|notifications|border-exclusion|area-picker)" },
	no_anim = true,
})

hl.layer_rule({
	name = "caelestia-drawers-fade",
	match = { namespace = "caelestia-(drawers|background)" },
	animation = "fade",
})

hl.layer_rule({
	name = "caelestia-border-exclusion-order",
	match = { namespace = "caelestia-border-exclusion" },
	order = 1,
})

hl.layer_rule({
	name = "caelestia-bar-order",
	match = { namespace = "caelestia-bar" },
	order = 2,
})

hl.layer_rule({
	name = "caelestia-xray",
	match = { namespace = "caelestia-(border|launcher|bar|sidebar|navbar|mediadisplay|sc.*)" },
	xray = true,
})

hl.layer_rule({
	name = "caelestia-blur",
	match = { namespace = "caelestia-.*" },
	blur = true,
})

hl.layer_rule({
	name = "quickshell-blur",
	match = { namespace = "qs-.*" },
	blur = true,
})

hl.layer_rule({
	name = "caelestia-ignore-alpha",
	match = { namespace = "caelestia-.*" },
	ignore_alpha = 0.57,
})
