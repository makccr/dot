#!/usr/bin/env bash

DEVICE="synaptics-tm3625-010"
STATE="$XDG_RUNTIME_DIR/waybar-touchpad-state"

if [[ ! -f "$STATE" ]]; then
    echo "enabled" > "$STATE"
fi

CURRENT=$(cat "$STATE")

if [[ "$1" == "toggle" ]]; then
    if [[ "$CURRENT" == "enabled" ]]; then
        NEXT="disabled"
        VALUE="false"
    else
        NEXT="enabled"
        VALUE="true"
    fi

    if hyprctl keyword "device[$DEVICE]:enabled" "$VALUE" >/dev/null; then
        echo "$NEXT" > "$STATE"
        CURRENT="$NEXT"
    fi
fi

if [[ "$CURRENT" == "enabled" ]]; then
    printf '{"text":"󰟸","class":"enabled","tooltip":"Trackpad enabled"}\n'
else
    printf '{"text":"󰟸","class":"disabled","tooltip":"Trackpad disabled"}\n'
fi
