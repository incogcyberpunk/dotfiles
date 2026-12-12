-- WINDOW RULES
-- https://wiki.hypr.land/0.55.0/Configuring/Basics/Window-Rules/

-- Float nwg-displays window
hl.window_rule({
	name = "nwg-displays-float",
	match = {
		class = "nwg-displays",
		title = "nwg-displays",
	},
	float = true,
	size = { 1200, 600 },
	rounding = 15,
	border_color = "#89b4fa",
})

-- Open the tmuxSetup script in workspace 3 silently
hl.window_rule({
	name = "tmuxSetup-workspace-3",
	match = {
		class = "dev.incog.tmux",
	},
	workspace = 3,
	no_initial_focus = true,
})

-- Open spotify workspace 4
hl.window_rule({
	name = "spotify-workspace-4",
	match = {
		class = "Spotify",
	},
	workspace = 4,
	no_initial_focus = true,
})

-- Open discord workspace 15
hl.window_rule({
	name = "discord-workspace-5",
	match = {
		class = "equibop",
	},
	workspace = 15,
	no_initial_focus = true,
})

-- Open pwvucontrol in float
hl.window_rule({
	name = "pwvucontrol-float",
	match = {
		class = "com.saivert.pwvucontrol",
	},
	float = true,
	size = { 900, 400 },
	rounding = 15,
	border_color = "#89b4fa",
})

-- Enable notifications on lockscreen
hl.layer_rule({
	name = "notifications-on-lockscreen",
	match = {
		namespace = "swaync-notification-window",
	},
	above_lock = 1,
})

-- Float the QR code popup from ~/sysScripts/showQR.sh. No size here: the
-- script sizes the window to fit the QR, which a fixed size would cut off.
hl.window_rule({
	name = "showQR-float",
	match = {
		class = "qr.popup",
	},
	float = true,
	rounding = 15,
	border_color = "#89b4fa",
})

-- Float print utility window
hl.window_rule({
	name = "system-config-printer-float",
	match = {
		class = "system-config-printer",
	},
	float = true,
	size = { 800, 600 },
	rounding = 15,
})

-- Hide Zoom's annotation overlay (title "annotate_toolbar"). Zoom opens it on
-- hover over a screen share. Tiled, it splits the screen and flickers in a
-- loop; floating, it covers half the meeting. Parking it on a special
-- workspace that is never shown disables it in practice.
hl.window_rule({
	name = "zoom-annotate-toolbar-hide",
	match = {
		class = "^(zoom)$",
		title = "^(annotate_toolbar)$",
	},
	workspace = "special:zoom-hidden silent",
	float = true,
	no_initial_focus = true,
	no_focus = true,
	focus_on_activate = false,
})

-- Always float satty (screenshot annotation) and center it
hl.window_rule({
	name = "satty-float",
	match = {
		class = "com.gabm.satty",
	},
	float = true,
	center = true,
})
