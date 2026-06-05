#!/usr/bin/env bash

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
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

# Validate disk exists
if [ ! -b "$DISK" ]; then
    echo -e "${RED}Error: $DISK is not a valid block device${NC}"
    exit 1
fi

# Warning and confirmation
echo -e "${YELLOW}WARNING: This will DESTROY ALL DATA on $DISK${NC}"
echo "This script will:"
echo "  1. Create a 1GB EFI partition"
echo "  2. Create a root partition with remaining space"
echo "  3. Format partitions"
echo "  4. Update hardware-configuration.nix with UUIDs"
echo ""
read -p "Are you sure you want to continue? (yes/no): " confirm

if [ "$confirm" != "yes" ]; then
    echo "Aborted."
    exit 0
fi

# Get the directory where the script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
HARDWARE_CONFIG="$PROJECT_ROOT/hosts/nidarin-desktop/hardware-configuration.nix"

echo -e "${GREEN}Starting disk preparation...${NC}"

# Unmount any mounted partitions
echo "Unmounting any mounted partitions..."
umount "${DISK}"* 2>/dev/null || true

# Create partitions
echo "Creating partitions..."
if [[ "$DISK" == *"nvme"* ]]; then
    # NVMe disks have partitions like nvme0n1p1, nvme0n1p2
    EFI_PART="${DISK}p1"
    ROOT_PART="${DISK}p2"
else
    # SATA/SCSI disks have partitions like sda1, sda2
    EFI_PART="${DISK}1"
    ROOT_PART="${DISK}2"
fi

# Create partition table and partitions
parted -s "$DISK" mklabel gpt
parted -s "$DISK" mkpart primary fat32 1MiB 1GiB
parted -s "$DISK" set 1 boot on
parted -s "$DISK" mkpart primary ext4 1GiB 100%

# Wait for kernel to recognize partitions
sleep 2
partprobe "$DISK"
sleep 2

# Format partitions
echo "Formatting EFI partition..."
mkfs.vfat -F 32 -n EFI "$EFI_PART"

echo "Formatting root partition..."
mkfs.ext4 -L nixos "$ROOT_PART"

# Get UUIDs
echo "Getting UUIDs..."
EFI_UUID=$(blkid -s UUID -o value "$EFI_PART")
ROOT_UUID=$(blkid -s UUID -o value "$ROOT_PART")

if [ -z "$EFI_UUID" ] || [ -z "$ROOT_UUID" ]; then
    echo -e "${RED}Error: Could not get UUIDs${NC}"
    exit 1
fi

echo -e "${GREEN}UUIDs detected:${NC}"
echo "  EFI: $EFI_UUID"
echo "  Root: $ROOT_UUID"

# Update hardware-configuration.nix
echo "Updating hardware-configuration.nix..."

if [ ! -f "$HARDWARE_CONFIG" ]; then
    echo -e "${RED}Error: hardware-configuration.nix not found at $HARDWARE_CONFIG${NC}"
    exit 1
fi

# Create backup
cp "$HARDWARE_CONFIG" "$HARDWARE_CONFIG.backup"

# Replace UUIDs in the file
sed -i "s|REPLACE_WITH_YOUR_ROOT_UUID|$ROOT_UUID|g" "$HARDWARE_CONFIG"
sed -i "s|REPLACE_WITH_YOUR_BOOT_UUID|$EFI_UUID|g" "$HARDWARE_CONFIG"

echo -e "${GREEN}Done!${NC}"
echo ""
echo "Disk preparation complete:"
echo "  EFI partition: $EFI_PART (UUID: $EFI_UUID)"
echo "  Root partition: $ROOT_PART (UUID: $ROOT_UUID)"
echo ""
echo "hardware-configuration.nix has been updated."
echo "Backup saved to: $HARDWARE_CONFIG.backup"
echo ""
echo "Next steps:"
echo "  1. Mount partitions:"
echo "     sudo mount $ROOT_PART /mnt"
echo "     sudo mkdir -p /mnt/boot"
echo "     sudo mount $EFI_PART /mnt/boot"
echo "  2. Install NixOS:"
echo "     sudo nixos-install --flake $PROJECT_ROOT#nidarin-desktop"
