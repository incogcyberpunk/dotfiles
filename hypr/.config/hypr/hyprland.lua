--   _   _                  _                 _
--  | | | |_   _ _ __  _ __| | __ _ _ __   __| |
--  | |_| | | | | '_ \| '__| |/ _` | '_ \ / _` |
--  |  _  | |_| | |_) | |  | | (_| | | | | (_| |
--  |_| |_|\__, | .__/|_|  |_|\__,_|_| |_|\__,_|
--         |___/|_|

-- Monitor
-- monitors.lua is local (written by SUPER+P / nwg-displays, gitignored).
-- A fresh clone has none, so fall back to the committed default layout.
if package.searchpath("monitors", package.path) then
	require("monitors")
else
	require("monitorsDefault")
end

-- Workspace Rules
require("workspaces")

-- Cursor
require("conf.cursor")

-- Plugins
require("plugins.dynamic-cursors")

-- Touchpad
require("conf.touchpad")

-- Environment
require("conf.environment")

-- Autostart
require("conf.autostart")

-- Load configuration files
require("conf.decoration")
require("conf.variables")
require("conf.layout")
require("conf.misc")
require("conf.windowrule")
require("conf.keybindings.appKeybinds")
require("conf.keybindings.audioKeybinds")
require("conf.keybindings.audioSubmap")
require("conf.keybindings.brightnessSubmap")
require("conf.keybindings.default")
require("conf.keybindings.disableKeybinds")
require("conf.keybindings.fnKeybinds")
require("conf.keybindings.hyprshade")
require("conf.keybindings.laptopLid")
require("conf.keybindings.screenshot")
require("conf.keybindings.utilites")
require("conf.keybindings.windowSubmap")
require("conf.keybindings.workspaceKeybinds")

-- Load animations
require("conf.animation")

-- Permissions
require("conf.permissions")

-- Gestures
require("conf.gestures")

-- Battery profile overrides (must load last)
require("conf.batteryProfile")
