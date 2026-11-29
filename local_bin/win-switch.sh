#!/bin/sh

windows=$(wmctrl -l | grep -v -i "polybar" | grep -v -i "scratchpad")
[ -z "$windows" ] && exit 0

title=$(echo "$windows" | awk '{$1=$2=$3=""; print substr($0,4)}' | dmenu -i \
	-fn "Terminess Nerd Font Mono:size=11" \
	-nb "#000000" \
	-nf "#777777" \
	-sb "#222222" \
	-sf "#ffffff" \
	-l 10 \
	-p "windows:")

[ -z "$title" ] && exit 0

id=$(echo "$windows" | grep -F " $title" | awk '{print $1}' | head -n1)
[ -n "$id" ] && wmctrl -i -a "$id"
