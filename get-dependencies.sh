#!/bin/sh

set -eu

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --noconfirm oxipng

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano

# Comment this out if you need an AUR package
make-aur-package --chaotic-aur vcmi

# Use the upstream 512x512 icon and optimize it for the metadata sidecar.
mkdir -p ./AppDir
ICON_URL=https://raw.githubusercontent.com/vcmi/vcmi/develop/clientapp/icons/vcmiclient.512x512.png
curl -fsSL --retry 3 "$ICON_URL" -o /tmp/vcmiclient.png
oxipng -o max --strip safe /tmp/vcmiclient.png
cp /tmp/vcmiclient.png ./AppDir/.DirIcon
cp /tmp/vcmiclient.png ./AppDir/vcmiclient.png
