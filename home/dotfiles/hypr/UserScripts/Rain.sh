#!/bin/bash

# Launch terminal_rain directly
terminal_rain --speed 2 --density 5 &
RAIN_PID=$!

# Give it a moment to spawn
sleep 0.5

# Force it to behave like a wallpaper overlay in Hyprland
hyprctl dispatch movetoworkspace special:rain
hyprctl dispatch fullscreenwindow
hyprctl dispatch movetoworkspace back

wait $RAIN_PID
