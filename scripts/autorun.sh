#!/usr/bin/env bash

lxpolkit &
dunst -config ~/.config/awesome/dunst/dunstrc &
picom --config ~/.config/awesome/picom/picom.conf -b &
feh --bg-fill ~/.config/awesome/wallpaper/wallhaven-d697og_3440x1440.png &

# First-login welcome (shown once, dismissable)
if [ ! -f "$HOME/.cache/awesome/welcomed" ]; then
	mkdir -p "$HOME/.cache/awesome"
	touch "$HOME/.cache/awesome/welcomed"
	(sleep 3; notify-send -u normal -t 15000 \
		"Welcome to AwesomeWM" \
		"Press Super + / anytime to see all keybindings.&#10;See ~/QUICKSTART-awesome.md for a cheat sheet.") &
fi
