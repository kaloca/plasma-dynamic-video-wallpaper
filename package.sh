#!/bin/sh

set -e

VERSION=$(sed -n 's/.*"Version": "\([^"]*\)".*/\1/p' package/metadata.json)
PACKAGE_FILE="dynamic-video-wallpaper-v${VERSION}.tar.gz"

rm -f "$PACKAGE_FILE"
tar -C package --exclude="./contents/ui/tools" -czf "$PACKAGE_FILE" .
echo "Generated $PACKAGE_FILE"
