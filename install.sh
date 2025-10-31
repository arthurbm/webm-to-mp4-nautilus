#!/bin/bash
# WebM to MP4 Converter - Installation Script
# This script installs the converter to your Nautilus context menu

set -e  # Exit on error

echo "=================================="
echo "WebM to MP4 Converter - Installer"
echo "=================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if running on Linux
if [[ "$OSTYPE" != "linux-gnu"* ]]; then
    echo -e "${RED}Error: This installer only works on Linux.${NC}"
    exit 1
fi

# Check for required commands
echo "Checking dependencies..."

# Check FFmpeg
if ! command -v ffmpeg &> /dev/null; then
    echo -e "${YELLOW}Warning: FFmpeg is not installed.${NC}"
    echo "Installing FFmpeg..."
    sudo apt update
    sudo apt install -y ffmpeg
    echo -e "${GREEN}✓ FFmpeg installed${NC}"
else
    echo -e "${GREEN}✓ FFmpeg found${NC}"
fi

# Check notify-send
if ! command -v notify-send &> /dev/null; then
    echo -e "${YELLOW}Warning: notify-send is not installed.${NC}"
    echo "Installing libnotify-bin..."
    sudo apt install -y libnotify-bin
    echo -e "${GREEN}✓ libnotify-bin installed${NC}"
else
    echo -e "${GREEN}✓ notify-send found${NC}"
fi

echo ""
echo "Installing script..."

# Create Nautilus scripts directory if it doesn't exist
SCRIPTS_DIR="$HOME/.local/share/nautilus/scripts"
mkdir -p "$SCRIPTS_DIR"
echo -e "${GREEN}✓ Scripts directory ready${NC}"

# Copy the script
SCRIPT_SOURCE="./scripts/convert-to-mp4"
SCRIPT_DEST="$SCRIPTS_DIR/Convert to MP4"

if [ ! -f "$SCRIPT_SOURCE" ]; then
    echo -e "${RED}Error: Script file not found at $SCRIPT_SOURCE${NC}"
    echo "Make sure you're running this from the project directory."
    exit 1
fi

cp "$SCRIPT_SOURCE" "$SCRIPT_DEST"
chmod +x "$SCRIPT_DEST"
echo -e "${GREEN}✓ Script installed to: $SCRIPT_DEST${NC}"

# Restart Nautilus
echo ""
echo "Restarting Nautilus..."
nautilus -q 2>/dev/null || true
sleep 1
echo -e "${GREEN}✓ Nautilus restarted${NC}"

echo ""
echo "=================================="
echo -e "${GREEN}Installation complete!${NC}"
echo "=================================="
echo ""
echo "How to use:"
echo "1. Right-click any .webm file in Nautilus"
echo "2. Select: Scripts → Convert to MP4"
echo "3. Wait for the notification"
echo "4. Your MP4 is ready!"
echo ""
echo "To uninstall, run: rm \"$SCRIPT_DEST\""
echo ""
echo -e "${YELLOW}Note: If the Scripts menu doesn't appear, try restarting Nautilus with: nautilus -q${NC}"
echo ""
