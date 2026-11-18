#!/bin/bash
# /* ---- 💫 https://github.com/JaKooLit 💫 ---- */  ##
# For changing Hyprland Layouts (Master or Dwindle) on the fly.
# SUPER+J/K adapt to the layout on their own (see configs/Keybinds.lua).

notif="$HOME/.config/swaync/images/ja.png"

LAYOUT=$(hyprctl -j getoption general:layout | jq -r '.str')

case $LAYOUT in
"master")
	hyprctl eval 'hl.config({ general = { layout = "dwindle" } })'
	notify-send -e -u low -i "$notif" " Dwindle Layout"
	;;
"dwindle")
	hyprctl eval 'hl.config({ general = { layout = "master" } })'
	notify-send -e -u low -i "$notif" " Master Layout"
	;;
*) ;;
esac
