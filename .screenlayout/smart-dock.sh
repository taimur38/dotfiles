#!/bin/bash
WALLPAPER="/home/taimur/Downloads/wallpapers/pink-floyd-gruvbox.jpg"

if xrandr | grep -q "^DP-2-3 connected"; then
    sh ~/.screenlayout/dock-minimal.sh
elif xrandr | grep -q "^DP-2 connected"; then
    sh ~/.screenlayout/work4k.sh
else
    # Unknown external: find any connected output that isn't eDP-1
    EXTERNAL=$(xrandr | grep ' connected' | grep -v '^eDP-1' | awk '{print $1}' | head -1)
    if [ -n "$EXTERNAL" ]; then
        # Turn off all known outputs except eDP-1 and EXTERNAL
        OFFS=""
        for out in DP-1 DP-2 DP-2-1 DP-2-2 DP-2-3 HDMI-1 HDMI-2; do
            [ "$out" != "$EXTERNAL" ] && OFFS="$OFFS --output $out --off"
        done
        # Mirror at best common resolution: 2K if supported, else 1080p
        if xrandr | grep -A 30 "^${EXTERNAL} connected" | grep -q '2560x1440'; then
            RES="2560x1440"
        else
            RES="1920x1080"
        fi
        xrandr --output eDP-1 --primary --mode "$RES" --pos 0x0 \
               --output "$EXTERNAL" --mode "$RES" --same-as eDP-1 \
               $OFFS
    else
        sh ~/.screenlayout/regular.sh
    fi
fi

feh --bg-scale "$WALLPAPER"
~/.config/i3/polybar.sh
