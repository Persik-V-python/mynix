#!/usr/bin/env bash

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo -e "${RED}Error: This script must be run as root${NC}"
    echo "Usage: sudo $0 <disk>"
    exit 1
fi

# Check arguments
if [ $# -eq 0 ]; then
    echo -e "${RED}Error: No disk specified${NC}"
    echo "Usage: $0 <disk>"
    echo "Example: $0 /dev/nvme0n1"
    echo "         $0 /dev/sda"
    exit 1
fi

DISK="$1"

# Get the directory where the script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

# Determine partition names based on disk type
if [[ "$DISK" == *"nvme"* ]]; then
    EFI_PART="${DISK}p1"
    ROOT_PART="${DISK}p2"
else
    EFI_PART="${DISK}1"
    ROOT_PART="${DISK}2"
fi

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}   NixOS Installation Script${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Step 1: Run prepare script
echo -e "${YELLOW}Step 1: Preparing disk...${NC}"
"$SCRIPT_DIR/prepare-disk.sh" "$DISK"

if [ $? -ne 0 ]; then
    echo -e "${RED}Disk preparation failed!${NC}"
    exit 1
fi

echo ""
echo -e "${GREEN}Disk preparation completed successfully!${NC}"
echo ""

# Step 2: Mount partitions
echo -e "${YELLOW}Step 2: Mounting partitions...${NC}"

# Unmount just in case
umount -R /mnt 2>/dev/null || true

# Mount root
mkdir -p /mnt
mount "$ROOT_PART" /mnt

# Mount boot
mkdir -p /mnt/boot
mount "$EFI_PART" /mnt/boot

echo -e "${GREEN}Partitions mounted:${NC}"
echo "  Root: $ROOT_PART → /mnt"
echo "  EFI:  $EFI_PART → /mnt/boot"
echo ""

# Step 3: Install NixOS
echo -e "${YELLOW}Step 3: Installing NixOS...${NC}"
echo -e "${BLUE}This may take a while. Please wait...${NC}"
echo ""

nixos-install --flake "$PROJECT_ROOT#nidarin-desktop"

if [ $? -ne 0 ]; then
    echo -e "${RED}NixOS installation failed!${NC}"
    echo "Check the error messages above."
    exit 1
fi

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}   NixOS Installation Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "  1. Set root password:"
echo "     sudo passwd"
echo ""
echo "  2. Set user password:"
echo "     sudo passwd nidarin"
echo ""
echo "  3. Reboot:"
echo "     sudo reboot"
echo ""
echo -e "${YELLOW}After reboot, login as 'nidarin' through SDDM.${NC}"
