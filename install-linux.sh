#!/usr/bin/env bash
REPO="EduardoNGomes/gcai-binaries"
BIN=gcai
INSTALL_PATH=/usr/local/bin/$BIN

FILE="gcai"
URL="https://github.com/$REPO/releases/latest/download/$FILE"

echo "Downloading $FILE..."
curl -L "$URL" -o "$FILE"

if [ ! -f "$INSTALL_PATH" ]; then
    echo "Instaling $BIN em /usr/local/bin..."
    sudo cp "$BIN" "$INSTALL_PATH"
    sudo chmod 755 "$INSTALL_PATH"
else
	echo "$BIN already exists in /usr/local/bin, updating..."
    sudo cp "$BIN" "$INSTALL_PATH"
    sudo chmod 755 "$INSTALL_PATH"
fi

rm -rf "$FILE"
echo "✔ Installation complete!"

