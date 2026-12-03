-- Display mode menu (Win+P style): 1 Laptop, 2 Duplicate, 3 Extend, 4 External, 5 Custom
hl.bind("SUPER + P", hl.dsp.exec_cmd("pkill rofi || ~/.config/hypr/scripts/displayMenu.sh"))
-- SUPER+SHIFT+P is taken by the monitor screenshot, so nwg-displays lives on SUPER+CTRL+P
hl.bind("SUPER + CTRL + P", hl.dsp.exec_cmd("nwg-displays"))
hl.bind("ALT + V", hl.dsp.exec_cmd("vlc"))
hl.bind("SUPER + W", hl.dsp.exec_cmd("ghosttty -e zsh -c impala"))
