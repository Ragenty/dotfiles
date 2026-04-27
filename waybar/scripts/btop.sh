#!/bin/bash
WORKSPACE=$(hyprctl activeworkspace -j | jq -r '.id')

if hyprctl clients -j | jq -e --arg ws "$WORKSPACE" '.[] | select(.title == "btop" and (.workspace.id | tostring) == $ws)' >/dev/null; then
    hyprctl dispatch focuswindow title:btop
else
    kitty btop
fi