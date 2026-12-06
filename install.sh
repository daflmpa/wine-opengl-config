#!/bin/bash
# Wine OpenGL Force Installer - Single command setup
# Usage: curl -fsSL https://raw.githubusercontent.com/daflmpa/wine-opengl-config/master/install.sh | bash

set -e

echo "🍷 Wine OpenGL Force Setup"
echo "=========================="

# Add Wine OpenGL environment variables to ~/.bashrc
BASHRC="$HOME/.bashrc"
MARKER="# Wine: Force OpenGL, disable Vulkan"

if ! grep -q "$MARKER" "$BASHRC" 2>/dev/null; then
    echo "📝 Adding Wine OpenGL config to $BASHRC"
    cat >> "$BASHRC" << 'WINE_EOF'

# Wine: Force OpenGL, disable Vulkan
export VK_ICD_FILENAMES=""
export VK_DRIVER_FILES=""
export WINE_VULKAN=0
export DXVK_HUD=0
export DXVK_CONFIG_FILE=""
export MESA_VK_DEVICE_SELECT=""
export MESA_VK_DEVICE_SELECT_FORCE_DEFAULT_DEVICE=1
export VKD3D_CONFIG=force_host_memory_alloc
export WINEDEBUG=-vulkan
WINE_EOF
    echo "✅ Added to ~/.bashrc"
else
    echo "✅ Already configured in ~/.bashrc"
fi

# Install wine32 if missing
if ! dpkg -l | grep -q "^ii  wine32:i386"; then
    echo "📦 Installing wine32:i386..."
    sudo apt-get update && sudo apt-get install -y wine32:i386
    echo "✅ wine32 installed"
else
    echo "✅ wine32:i386 already installed"
fi

# Reload bashrc
source "$BASHRC"

echo ""
echo "🎉 Done! Wine will now use OpenGL instead of Vulkan"
echo "   Test with: wine --version"
echo "   Run any Windows app: wine program.exe"
