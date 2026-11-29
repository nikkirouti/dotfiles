#!/bin/sh

case "$2" in
	*Volume*|*Screenshot*|*Game*|*Now*)
		exit 0
		;;
esac

pw-play /usr/share/sounds/freedesktop/stereo/message.oga 2>/dev/null &
