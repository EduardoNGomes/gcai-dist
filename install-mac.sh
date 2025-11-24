#!/usr/bin/env bash

set -e

REPO="EduardoNGomes/gcai-binaries"
INSTALL_PATH="/usr/local/bin/gcai"

# Detect architecture
ARCH=$(uname -m)
if [[ "$ARCH" == "arm64" ]]; then
    FILE="gcai-macos-arm"
else
    FILE="gcai-macos"
fi

URL="https://github.com/$REPO/releases/latest/download/$FILE"

echo "📦 Downloading $FILE for architecture: $ARCH..."
curl -L "$URL" -o "$FILE"

echo "🔧 Installing gcai to $INSTALL_PATH..."
sudo cp "$FILE" "$INSTALL_PATH"
sudo chmod 755 "$INSTALL_PATH"

echo "✅ gcai installed successfully!"
echo "▶ Run: gcai --help"
