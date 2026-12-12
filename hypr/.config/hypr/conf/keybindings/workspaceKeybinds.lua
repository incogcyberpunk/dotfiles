-- dont_inhibit: apps such as virt-manager VMs can ask Hyprland to stop
-- handling shortcuts (keyboard-shortcuts-inhibit) while they hold the keyboard.
-- Binds with dont_inhibit = true ignore that request, so SUPER/ALT + N still
-- switch workspaces from inside a VM.
-- allow_input_capture: keeps a bind working while an app captures all
-- keyboard and mouse input to forward it to another computer (keyboard/mouse
-- sharing tools). Nothing here uses that, and it does not help with VMs,
-- which use the inhibit protocol above.

local mainMod = "SUPER"
local altMod = "ALT"

-- Move every window on the current workspace to workspace ws and follow them
local function moveAllWindows(ws)
    for _, w in pairs(hl.get_windows({ workspace = hl.get_active_workspace() })) do
        hl.dispatch(hl.dsp.window.move({ window = w, workspace = ws, follow = true }))
    end
end

for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }), { dont_inhibit = true })
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
    hl.bind(mainMod .. " + CTRL + " .. key, function() moveAllWindows(i) end)
end

for i = 11, 20 do
    local key = i % 10
    hl.bind(altMod .. " + " .. key, hl.dsp.focus({ workspace = i }), { dont_inhibit = true })
    hl.bind(altMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
    hl.bind(altMod .. " + CTRL + " .. key, function() moveAllWindows(i) end)
end

hl.bind("ALT + TAB", hl.dsp.window.cycle_next())
hl.bind(mainMod .. " + TAB", hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + SHIFT + TAB", hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
