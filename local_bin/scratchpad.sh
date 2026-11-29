#!/bin/sh

PID=$(pgrep -f "kitty --class scratchpad" | head -n1)

if [ -n "$PID" ]; then
    kill "$PID"
else
    kitty --class scratchpad --name scratchpad \
          -o remember_window_size=no \
          -o initial_window_width=950 \
          -o initial_window_height=550 &
fi
