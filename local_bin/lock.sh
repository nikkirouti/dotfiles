#!/bin/sh

pgrep -x xsecurelock >/dev/null && exit 0

export XSECURELOCK_SAVER=saver_blank
export XSECURELOCK_AUTH_BACKGROUND_COLOR="#000000"
export XSECURELOCK_AUTH_FOREGROUND_COLOR="#ffffff"
export XSECURELOCK_AUTH_WARNING_COLOR="#777777"
export XSECURELOCK_FONT="Terminess Nerd Font Mono"
export XSECURELOCK_SHOW_USERNAME=1
export XSECURELOCK_SHOW_HOSTNAME=1
export XSECURELOCK_NO_COMPOSITE=1

exec xsecurelock
