#!/usr/bin/env bash
#  _   _                  _     _ _
# | | | |_   _ _ __  _ __(_) __| | | ___
# | |_| | | | | '_ \| '__| |/ _` | |/ _ \
# |  _  | |_| | |_) | |  | | (_| | |  __/
# |_| |_|\__, | .__/|_|  |_|\__,_|_|\___|
#        |___/|_|
#

SERVICE="hypridle.service"
if [[ "$1" == "toggle" ]]; then
    if systemctl --user is-active --quiet "$SERVICE"; then
        systemctl --user stop "$SERVICE" && notify-send "Hypridle" "Hypridle has been stopped."
    else
        systemctl --user start "$SERVICE" && notify-send "Hypridle" "Hypridle has been started."
    fi
fi
