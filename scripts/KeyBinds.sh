#!/bin/bash
# /* ---- 💫 https://github.com/JaKooLit 💫 ---- */  ##
# Searchable enabled keybinds using rofi

# Kill yad to not interfere with this binds
pkill yad || true

# Check if rofi is already running
if pidof rofi > /dev/null; then
  pkill rofi
fi

# Define the config files (Lua since Hyprland 0.55)
KEYBINDS_FILES=(
    "$HOME/.config/hypr/configs/Keybinds.lua"
    "$HOME/.config/hypr/UserConfigs/UserKeybinds.lua"
    "$HOME/.config/hypr/UserConfigs/Laptops.lua"
)

# Keep the hl.bind lines and make them readable: mainMod .. " + Q" -> SUPER + Q
KEYBINDS=$(cat "${KEYBINDS_FILES[@]}" 2>/dev/null | grep -E '^\s*hl\.bind\(' \
    | sed -E -e 's/^\s*hl\.bind\(//' -e 's/mainMod \.\. "/"SUPER/' -e 's/^"([^"]*)", /\1  →  /' \
              -e 's/(scriptsDir|UserScripts) \.\. "\/?//g' -e 's/hl\.dsp\.//')

# check for any keybinds to display
if [[ -z "$KEYBINDS" ]]; then
    echo "No keybinds found."
    exit 1
fi

# Use rofi to display the keybinds
echo "$KEYBINDS" | rofi -dmenu -i -p "Keybinds" -config ~/.config/rofi/config-keybinds.rasi