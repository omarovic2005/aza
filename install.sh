#!/bin/sh
# Enigma2 Plugin Installer Script

PLUGIN_NAME="YourPluginName"
ZIP_URL="https://raw.githubusercontent.com/omarovic2005/YOUR_REPO/main/plugin.zip"
TMP_ZIP="/tmp/${PLUGIN_NAME}.zip"
PLUGIN_DIR="/usr/lib/enigma2/python/Plugins/Extensions"

echo "Downloading ${PLUGIN_NAME}..."
wget -q --no-check-certificate "${ZIP_URL}" -O "${TMP_ZIP}"

if [ ! -f "${TMP_ZIP}" ]; then
    echo "Error: Failed to download ${PLUGIN_NAME}."
    exit 1
fi

echo "Removing old version if present..."
rm -rf "${PLUGIN_DIR}/${PLUGIN_NAME}"

echo "Extracting ${PLUGIN_NAME}..."
unzip -oq "${TMP_ZIP}" -d "${PLUGIN_DIR}/"

echo "Cleaning up..."
rm -f "${TMP_ZIP}"

echo "Installation complete! Restarting Enigma2 GUI..."
killall -9 enigma2
exit 0
