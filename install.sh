#!/bin/sh

set -e

if [ "$(whoami)" = root ];
then
    echo "Please do not run this script as root or using sudo"
    exit 1
fi

PLUGIN_ID="kaloca.dynamic.video.wallpaper"
LOCAL_PACKAGE_DIR="$HOME/.local/share/plasma/wallpapers/$PLUGIN_ID"

if command -v kpackagetool6 >/dev/null 2>&1; then
    if kpackagetool6 --type Plasma/Wallpaper --show "$PLUGIN_ID" >/dev/null 2>&1; then
        kpackagetool6 --type Plasma/Wallpaper --remove "$PLUGIN_ID"
    fi
    kpackagetool6 --type Plasma/Wallpaper --install package
    echo "Installed $PLUGIN_ID to $LOCAL_PACKAGE_DIR"
    echo "Restart Plasma if it does not appear immediately: systemctl --user restart plasma-plasmashell.service"
    exit 0
fi

if [ -d "build" ]; then
    rm -rf build
fi

# install plugin
cmake -B build -S .
cmake --build build
sudo cmake --install build

# remove KDE Store / kpackagetool6 install so it doesn't override the system-wide one
echo "Removing previous install (if exists) from $HOME/.local/share/plasma/wallpapers/"
rm -r "$HOME/.local/share/plasma/wallpapers/kaloca.dynamic.video.wallpaper/" 2>/dev/null || true
echo "Done"
