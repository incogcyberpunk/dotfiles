#!/usr/bin/env bash

# supress output by `> /dev/null` which redirects the std. o/p to /dev/null

if (pgrep spotify > /dev/null) ; then
    #
    # syntax of if => if (command's exit status)
    #
    if (hyprctl activewindow | grep -v grep | grep -iw spotify > /dev/null) ; then
        hyprctl dispatch 'hl.dsp.window.close()'
    else
        spotify
    fi
else
    hyprctl dispatch 'hl.dsp.exec_cmd("spotify")'
    sleep 1.5
    hyprctl dispatch 'hl.dsp.window.move({ window = "class:(?i)^spotify$", workspace = 4, follow = false })'
fi

