#!/usr/bin/env bash
# Win+P style display menu (rofi). Press 1-6 to pick instantly, or use arrows + Enter.
# All logic lives in displayMode.sh so a Quickshell popup can reuse it.

set -euo pipefail

mode_script="$HOME/.config/hypr/scripts/displayMode.sh"
status=$("$mode_script" status --json)
current=$(jq -r .mode <<<"$status")
connected=$(jq -r .connected <<<"$status")
custom_saved=$(jq -r .custom_saved <<<"$status")
external=$(jq -r '.external // "no external display"' <<<"$status")

# key  mode         label                 icon                       needs
entries=(
    "1|laptop|Laptop only|computer|"
    "2|duplicate|Duplicate|video-display|external"
    "3|extend|Extend|preferences-desktop-display|external"
    "4|external|External only|video-display|external"
    "5|custom|Custom layout|preferences-desktop-theme|custom"
    "6|edit-custom|Edit custom layout (nwg-displays)|nwg-displays|"
)

rows="" active="" selected=0 i=0
declare -a usable
for e in "${entries[@]}"; do
    IFS='|' read -r key mode label icon needs <<<"$e"
    ok=true
    [[ "$needs" == external && "$connected" != true ]] && ok=false
    [[ "$needs" == custom && "$custom_saved" != true ]] && ok=false
    usable[i]=$ok
    text="$key   $label"
    if [[ "$mode" == "$current" ]]; then
        text+="   <span alpha='60%'>(current)</span>"
        active=$i selected=$i
    fi
    $ok || text="<span alpha='40%'>$text</span>"
    rows+="$text\0icon\x1f$icon\n"
    i=$((i + 1))
done

set +e
choice=$(printf "%b" "$rows" | rofi -dmenu -i -no-custom -markup-rows -format i \
    -p "Display" -mesg "Connected: $external" \
    ${active:+-a "$active"} -selected-row "$selected" \
    -kb-custom-1 1 -kb-custom-2 2 -kb-custom-3 3 -kb-custom-4 4 -kb-custom-5 5 -kb-custom-6 6 \
    -theme-str 'window { width: 480px; } listview { lines: 6; columns: 1; } mode-switcher { enabled: false; }')
code=$?
set -e

case $code in
    0) idx=$choice ;;
    1) exit 0 ;; # cancelled
    1[0-5]) idx=$((code - 10)) ;;
    *) exit "$code" ;;
esac
[[ -z "$idx" ]] && exit 0

IFS='|' read -r _ mode label _ needs <<<"${entries[idx]}"
if [[ "${usable[idx]}" != true ]]; then
    case "$needs" in
        external) msg="No external display connected" ;;
        custom) msg="No custom layout saved yet. Use \"Edit custom layout\" first." ;;
    esac
    notify-send -a Display -u low -h string:x-canonical-private-synchronous:displayMode "$label unavailable" "$msg"
    exit 0
fi

exec "$mode_script" "$mode"
