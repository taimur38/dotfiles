#!/bin/bash
killall -q polybar
while pgrep -x polybar > /dev/null; do sleep 0.1; done

if xrandr --listactivemonitors | grep -qE "DP-2(-3)?$"; then
    polybar secondscreen &
else
    polybar mainscreen &
fi
