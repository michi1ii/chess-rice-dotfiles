#!/bin/sh
dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=dwl &
wlr-randr --output DP-1 --mode 1920x1080@60.633999 --pos 0,0 --output HDMI-A-1 --mode 1920x1080@144.000000 --pos 1920,0 &
waybar &
nm-applet --indicator &
swaybg -i /home/binnix/Pictures/wlp.png -m fill &
