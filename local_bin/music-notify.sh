#!/bin/sh

last_track=""

while true; do
    playerctl --follow metadata --format '{{status}}||{{artist}}||{{title}}' 2>/dev/null | while IFS= read -r line; do
        status=$(printf '%s' "$line" | awk -F '[|][|]' '{print $1}')
        artist=$(printf '%s' "$line" | awk -F '[|][|]' '{print $2}')
        title=$(printf '%s' "$line" | awk -F '[|][|]' '{print $3}')

        if [ "$status" = "Playing" ] && [ -n "$title" ]; then
            if [ -n "$artist" ]; then
                current="$artist — $title"
            else
                current="$title"
            fi

            if [ "$current" != "$last_track" ]; then
                last_track="$current"
                notify-send -u low -t 3500 -h string:x-dunst-stack-tag:music "Now playing" "$current"
            fi
        fi
    done
    sleep 3
done
