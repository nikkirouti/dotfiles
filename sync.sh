#!/bin/sh
set -e
DEST="$HOME/dotfiles"

echo "==> Synchronizing configs from ~/.config..."
mkdir -p "$DEST/config"
for dir in bspwm sxhkd kitty dunst gtk-3.0 polybar btop fastfetch mpv fontconfig; do
    rm -rf "$DEST/config/$dir"
    [ -d "$HOME/.config/$dir" ] && cp -r "$HOME/.config/$dir" "$DEST/config/"
done

# Fish (only config and vars)
mkdir -p "$DEST/config/fish"
[ -f "$HOME/.config/fish/config.fish" ] && cp "$HOME/.config/fish/config.fish" "$DEST/config/fish/"
[ -f "$HOME/.config/fish/fish_variables" ] && cp "$HOME/.config/fish/fish_variables" "$DEST/config/fish/"

# Zed (only settings and themes, no caches)
mkdir -p "$DEST/config/zed/themes"
[ -f "$HOME/.config/zed/settings.json" ] && cp "$HOME/.config/zed/settings.json" "$DEST/config/zed/"
[ -f "$HOME/.config/zed/themes/nikki.json" ] && cp "$HOME/.config/zed/themes/nikki.json" "$DEST/config/zed/themes/"

echo "==> Synchronization .gtkrc-2.0 and scripts from ~/.local/bin..."
mkdir -p "$DEST/local_bin"
[ -f "$HOME/.gtkrc-2.0" ] && cp "$HOME/.gtkrc-2.0" "$DEST/home/"
rm -rf "$DEST/local_bin"/*
cp -r "$HOME/.local/bin/"* "$DEST/local_bin/"

echo "==> Synchronizing system config Ly..."
mkdir -p "$DEST/system/etc/ly"
cp /etc/ly/config.ini "$DEST/system/etc/ly/"

echo "Done! All files have been successfully compiled into $DEST."
