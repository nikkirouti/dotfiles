#!/bin/bash

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=================================================="
echo "  Deployment monochrome BSPWM"
echo "=================================================="

echo "==> [1/6] Installing system packages.."
sudo pacman -Suy --noconfirm
if ! grep -q "\[cachyos\]" /etc/pacman.conf; then
    echo "Standard Arch (not CachyOS) detected — skipping CachyOS-specific packages.."
    mapfile -t NATIVE_PKGS < <(grep -vE '^(cachyos-gaming-meta|linux-cachyos-headers|#|$)' "$REPO_DIR/packages/pacman.txt")
else
    mapfile -t NATIVE_PKGS < <(grep -vE '^(#|$)' "$REPO_DIR/packages/pacman.txt")
fi
sudo pacman -S --needed --noconfirm "${NATIVE_PKGS[@]}"


echo "==> [2/6] Check yay and installing AUR-packages.."
if ! command -v yay >/dev/null 2>&1; then
    if grep -q "\[cachyos\]" /etc/pacman.conf; then
        echo "Installing yay.."
        sudo pacman -S --needed --noconfirm yay
    else
        git clone https://aur.archlinux.org/yay.git /tmp/yay
        (cd /tmp/yay && makepkg -si --noconfirm)
        rm -rf /tmp/yay
    fi
fi

mapfile -t AUR_PKGS < <(grep -vE '^(#|$)' "$REPO_DIR/packages/aur.txt")
yay -S --needed --noconfirm "${AUR_PKGS[@]}"

BACKUP_DIR="$HOME/.config_backup_$(date +%Y%m%d_%H%M%S)"
echo "==> [3/6] Backup old configs in $BACKUP_DIR.."
mkdir -p "$BACKUP_DIR"
for dir in "$REPO_DIR/config"/*; do
    name=$(basename "$dir")
    [ -d "$HOME/.config/$name" ] && mv "$HOME/.config/$name" "$BACKUP_DIR/"
done

echo "==> [4/6] Copying configs and scripts.."
mkdir -p "$HOME/.config" "$HOME/.local/bin" "$HOME/Pictures/Screenshots"
cp -r "$REPO_DIR/config/"* "$HOME/.config/"
cp -r "$REPO_DIR/local_bin/"* "$HOME/.local/bin"
[ -f "$REPO_DIR/home/.gtkrc-2.0" ] && cp "$REPO_DIR/home/.gtkrc-2.0" "$HOME/"

echo "==> Adapting paths for user $USER.."
grep -rlI "/home/nikki" "$HOME/.config" "$HOME/.local/bin" 2>/dev/null | xargs -r sed -i "s|/home/nikki|$HOME|g" 2>/dev/null || true

echo "==> [5/6] Configuring Ly, access permissions, and symlinks.."
sudo mkdir -p /etc/ly
sudo cp "$REPO_DIR/system/etc/ly/config.ini" /etc/ly/config.ini

chmod +x "$HOME/.config/bspwm/bspwmrc" "$HOME/.config/polybar/launch.sh" "$HOME/.local/bin/"*
sudo chmod u+s /usr/bin/physlock
[ -f /usr/bin/telegram-desktop ] && sudo ln -sf /usr/bin/telegram-desktop /usr/local/bin/telegram || true

echo "==> [6/6] Updating font cache and enabling Ly.."
fc-cache -fv >/dev/null
sudo systemctl disable sddm lightdm gdm 2>/dev/null || true
sudo systemctl enable ly

echo "=================================================="
echo "  Done! There are 3 manual steps left to perform on your hardware:"
echo "  1. If using a different monitor: check 'xrandr' and adjust the first line in ~/.config/bspwm/bspwmrc"
echo "  2. If you need a proxy: copy your private /etc/mihomo/config.yaml"
echo "  3. Reboot your PC: sudo reboot"
echo "=================================================="
