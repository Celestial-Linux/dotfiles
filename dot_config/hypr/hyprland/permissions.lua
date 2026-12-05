for _, permission in ipairs({
	{ binary = "/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", type = "screencopy", mode = "allow" },
	{ binary = "/usr/bin/grim", type = "screencopy", mode = "allow" },
	{ binary = "/usr/bin/hyprlock", type = "screencopy", mode = "allow" },
	{ binary = "/usr/bin/hyprpicker", type = "screencopy", mode = "allow" },
	{ binary = "/usr/bin/quickshell", type = "screencopy", mode = "allow" },
	-- Plugins loaded from the config can't ask for confirmation, so they need
	-- a rule. Only the packaged path is allowed: it is owned by root, while a
	-- build in the home directory could be replaced by any user program.
	{ binary = "/usr/lib64/hyprland/liquid-glass\\.so", type = "plugin", mode = "allow" },
}) do
	hl.permission(permission)
end
