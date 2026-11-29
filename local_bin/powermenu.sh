#!/bin/sh

OPTIONS="1. Lock\n2. Logout\n3. Reboot\n4. Poweroff"

CHOSEN=$(printf "$OPTIONS" | dmenu \
	-fn "Terminess Nerd Font Mono:size=11" \
	-nb "#000000" \
	-nf "#777777" \
	-sb "#222222" \
	-sf "#ffffff" \
	-l 4 \
	-p "action:")

case "$CHOSEN" in
	*Lock*)
		~/.local/bin/lock.sh
		;;
	*Logout*)
		pkill -f '[clipmenud'; pkill -x clipnotify; pkill -x sxhkd
		bspc quit
		;;
	*Reboot*)
		systemctl reboot
		;;
	*Poweroff*)
		systemctl poweroff
		;;
esac
