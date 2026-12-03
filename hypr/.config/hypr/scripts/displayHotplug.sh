#!/usr/bin/env bash
# Watches for display cables being plugged in or out and calls displayMode.sh.
# Started once from conf/autostart.lua. It sleeps until the kernel sends a
# display (drm) event, so it uses no CPU while nothing changes.

mode_script="$HOME/.config/hypr/scripts/displayMode.sh"
pidfile="${XDG_STATE_HOME:-$HOME/.local/state}/hypr-display/hotplug.pid"

# Stop an older copy (e.g. left over after Hyprland crashed), then record ours.
mkdir -p "$(dirname "$pidfile")"
[[ -f "$pidfile" ]] && kill "$(cat "$pidfile")" 2>/dev/null
echo $$ > "$pidfile"

declare -A was_connected

# Read every external port's status. With "act", call displayMode.sh for changes.
check_ports() {
    local file port status
    for file in /sys/class/drm/card*-*/status; do
        port=${file#/sys/class/drm/card*-} # card1-HDMI-A-1/status -> HDMI-A-1/status
        port=${port%/status}               # HDMI-A-1/status -> HDMI-A-1
        [[ "$port" == eDP-* || "$port" == Writeback-* ]] && continue

        status=$(<"$file")
        if [[ "$1" == act && "$status" != "${was_connected[$port]}" ]]; then
            if [[ "$status" == connected ]]; then
                "$mode_script" hotplug "$port"
            else
                "$mode_script" unplug "$port"
            fi
        fi
        was_connected[$port]=$status
    done
}

# Remember what is connected right now, so startup is not treated as a plug-in.
check_ports remember

# udevadm prints a line for every drm event; each one triggers a check.
exec 3< <(udevadm monitor --udev --subsystem-match=drm)
udev_pid=$!
trap 'kill "$udev_pid" 2>/dev/null' EXIT
while read -r _ <&3; do
    check_ports act
done
