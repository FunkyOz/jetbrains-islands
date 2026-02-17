#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ZED_CONFIG="$HOME/.config/zed"

echo "Installing JetBrains Islands theme for Zed..."

# Install color theme
mkdir -p "$ZED_CONFIG/themes"
cp "$SCRIPT_DIR/theme/jetbrains-islands.json" "$ZED_CONFIG/themes/"
echo "  Color theme installed to $ZED_CONFIG/themes/"

# Install icon extension
mkdir -p "$ZED_CONFIG/dev-extensions/jetbrains-islands-icons"
cp -R "$SCRIPT_DIR/icon-extension/"* "$ZED_CONFIG/dev-extensions/jetbrains-islands-icons/"
echo "  Icon extension copied to $ZED_CONFIG/dev-extensions/jetbrains-islands-icons/"

echo ""
echo "Done! Next steps:"
echo "  1. Open Zed"
echo "  2. Cmd+Shift+P -> 'install dev extension' -> select $ZED_CONFIG/dev-extensions/jetbrains-islands-icons/"
echo "  3. Cmd+Shift+P -> 'theme selector: toggle' -> pick 'JetBrains Islands Dark' or 'Light'"
echo "  4. Cmd+Shift+P -> 'icon theme selector: toggle' -> pick 'JetBrains Islands Icons Dark' or 'Light'"
