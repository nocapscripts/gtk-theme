#!/bin/bash
set -e

echo "Installing LightDM GTK Greeter tools..."
sudo pacman -S --noconfirm lightdm lightdm-gtk-greeter lightdm-gtk-greeter-settings

echo "Installing NordicGlass GTK theme..."
sudo mkdir -p /usr/share/themes
sudo cp -r NordicGlass /usr/share/themes/

echo "Setting LightDM GTK Greeter config..."

sudo mkdir -p /etc/lightdm

sudo tee /etc/lightdm/lightdm-gtk-greeter.conf >/dev/null <<EOF
[greeter]
theme-name=NordicGlass
icon-theme-name=Papirus-Dark
background=
EOF

echo "Enabling LightDM..."
sudo systemctl enable lightdm

echo "Done. Reboot or restart LightDM to apply changes."
