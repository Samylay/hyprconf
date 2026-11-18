#!/bin/bash
# /* ---- 💫 https://github.com/JaKooLit 💫 ---- */  ##
# For disabling touchpad (Hyprland 0.55+ Lua API).
# The device name is read from Touchpad_Device in ~/.config/hypr/UserConfigs/Laptops.lua
# use `hyprctl devices` to get your system touchpad device name

notif="$HOME/.config/swaync/images/ja.png"
laptops="$HOME/.config/hypr/UserConfigs/Laptops.lua"
device=$(sed -nE 's/^local Touchpad_Device = "(.*)"/\1/p' "$laptops")

export STATUS_FILE="$XDG_RUNTIME_DIR/touchpad.status"

set_touchpad() {
    printf "%s" "$1" >"$STATUS_FILE"
    hyprctl eval "hl.device({ name = \"$device\", enabled = $1 })"
}

enable_touchpad() {
    notify-send -u low -i "$notif" " Enabling" " touchpad"
    set_touchpad true
}

disable_touchpad() {
    notify-send -u low -i "$notif" " Disabling" " touchpad"
    set_touchpad false
}

if ! [ -f "$STATUS_FILE" ]; then
  enable_touchpad
else
  if [ "$(cat "$STATUS_FILE")" = "true" ]; then
    disable_touchpad
  elif [ "$(cat "$STATUS_FILE")" = "false" ]; then
    enable_touchpad
  fi
fi
