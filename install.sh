#!/bin/bash
set -e

echo "==> Updating system..."
sudo pacman -Syu --noconfirm

echo "==> Installing pacman packages..."
sudo pacman -S --needed --noconfirm - < pkglist.txt

echo "==> Installing yay..."
if ! command -v yay &>/dev/null; then
  git clone https://aur.archlinux.org/yay.git /tmp/yay
  cd /tmp/yay && makepkg -si --noconfirm
  cd ~/dotfiles
fi

echo "==> Installing AUR packages..."
yay -S --needed --noconfirm - < aur-pkglist.txt

echo "==> Applying dotfiles..."
cd ~/dotfiles
stow hypr
stow waybar

echo "==> Enabling services..."
sudo systemctl enable --now NetworkManager
sudo systemctl enable --now bluetooth
sudo systemctl enable --now sddm
systemctl --user enable --now pipewire wireplumber pipewire-pulse

echo "==> Done! Reboot."
