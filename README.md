# nidarin's NixOS Configuration

Personal NixOS flake configuration with Hyprland, NVIDIA RTX 2060, and nano as default editor.

## Features

- **Window Manager:** Hyprland (Wayland)
- **Display Manager:** SDDM
- **Terminal:** Kitty
- **Shell:** Zsh + Starship
- **Editor:** nano (default), VS Code
- **Browser:** Zen Browser
- **Theme:** Nord
- **GPU:** NVIDIA RTX 2060

## Prerequisites

- NixOS installation medium (USB)
- Internet connection
- This repository cloned to `/home/nidarin/nixos-config/mynix`

## Installation Steps

### 1. Boot from NixOS ISO

Download the NixOS GNOME or Plasma ISO from [nixos.org](https://nixos.org/download/) and boot from USB.

### 2. Partition and Format Disks

```bash
# List disks
lsblk

# Partition (example for UEFI + single disk)
sudo fdisk /dev/nvme0n1
# Create: 1G EFI partition (type 1), rest for root (type 83)

# Format
sudo mkfs.vfat -F 32 /dev/nvme0n1p1
sudo mkfs.ext4 /dev/nvme0n1p2

# Mount
sudo mount /dev/nvme0n1p2 /mnt
sudo mkdir -p /mnt/boot
sudo mount /dev/nvme0n1p1 /mnt/boot
```

### 3. Generate Base Configuration

```bash
sudo nixos-generate-config --root /mnt
```

### 4. Get UUIDs for hardware-configuration.nix

```bash
lsblk -f
# or
blkid
```

Note the UUIDs for your root and boot partitions.

### 5. Clone This Repository

```bash
# Install git first
nix-shell -p git

# Create directory and clone
git clone https://github.com/YOUR_USERNAME/nixos-config.git /mnt/home/nidarin/nixos-config
```

Or if you already have the repo on another device, copy it to `/mnt/home/nidarin/nixos-config/mynix/`.

### 6. Update hardware-configuration.nix

Edit `/mnt/home/nidarin/nixos-config/mynix/hosts/nidarin-desktop/hardware-configuration.nix`:

```nix
fileSystems."/" = {
  device = "/dev/disk/by-uuid-YOUR-ROOT-UUID";  # Replace with actual UUID
  fsType = "ext4";
};

fileSystems."/boot" = {
  device = "/dev/disk/by-uuid-YOUR-BOOT-UUID";   # Replace with actual UUID
  fsType = "vfat";
  options = [ "fmask=0077" "dmask=0077" ];
};
```

### 7. Install NixOS

```bash
# From the live ISO, run:
sudo nixos-install --flake /mnt/home/nidarin/nixos-config/mynix#nidarin-desktop
```

This will:
- Install the base system
- Create user `nidarin`
- Set up Hyprland, NVIDIA drivers, and all configured software

### 8. Set Password

```bash
# Set root password
sudo passwd

# Set nidarin password
sudo passwd nidarin
```

### 9. Reboot

```bash
sudo reboot
```

Remove the USB drive when prompted.

## Post-Installation

### First Login

After reboot, log in as `nidarin` through SDDM. Hyprland will start automatically.

### Rebuild Configuration

After making changes to the config:

```bash
# Full rebuild and switch
rebuild

# Or manually:
sudo nixos-rebuild switch --flake /home/nidarin/nixos-config/mynix#nidarin-desktop

# Test without activating permanently
rebuild-test

# Update flake inputs
flake-update
```

### Useful Aliases (pre-configured in Zsh)

| Alias | Command |
|-------|---------|
| `rebuild` | `sudo nixos-rebuild switch --flake ...` |
| `rebuild-test` | `sudo nixos-rebuild test --flake ...` |
| `flake-update` | `nix flake update` |
| `flake-check` | `nix flake check` |
| `list-generations` | `nixos-rebuild list-generations` |
| `ls` | `lsd` (modern ls) |
| `ll` | `lsd -la` |
| `open` | `xdg-open` |
| `fopen` | `nemo` (file manager) |

## Keybindings (Hyprland)

| Key | Action |
|-----|--------|
| `Super + Space` | Open Rofi launcher |
| `Super + D` | Open terminal (Kitty) |
| `Super + E` | Open file manager (Nemo) |
| `Super + B` | Open browser (Zen) |
| `Super + C` | Close window |
| `Super + F` | Fullscreen |
| `Super + V` | Toggle floating |
| `Super + Shift + L` | Lock screen (Hyprlock) |
| `Super + [1-0]` | Switch workspace |
| `Super + Shift + [1-0]` | Move window to workspace |
| `Print` | Screenshot window |
| `Shift + Print` | Screenshot region |
| `Caps Lock` | Toggle US/RU keyboard layout |

## Customization

### Change Wallpaper

1. Place your wallpaper in `mynix/assets/wallpapers/`
2. Update paths in:
   - `modules/home-manager/desktop/hyprpaper.nix`
   - `modules/home-manager/desktop/hyprlock.nix`

### Add/Remove Packages

Edit the appropriate module in `modules/home-manager/` or add to `home.nix`:

```nix
home.packages = with pkgs; [
  your-package-name
];
```

### Enable/Disable Modules

In `home.nix`, toggle modules:

```nix
waybar.enable = true;      # Enable Waybar
hyprpaper.enable = false;  # Disable Hyprpaper
```

## Troubleshooting

### NVIDIA Issues

If Hyprland doesn't start:
```bash
# Check NVIDIA module is loaded
lsmod | grep nvidia

# Check logs
journalctl -u display-manager
```

### Rebuild Failures

```bash
# Check flake syntax
nix flake check /home/nidarin/nixos-config/mynix

# Show build log
sudo nixos-rebuild switch --flake /home/nidarin/nixos-config/mynix#nidarin-desktop --show-trace
```

### Reset Home Manager

If home-manager state is corrupted:
```bash
home-manager switch --flake /home/nidarin/nixos-config/mynix#nidarin-desktop
```

## Structure

```
mynix/
├── flake.nix                          # Entry point
├── hosts/nidarin-desktop/
│   ├── configuration.nix              # System config
│   ├── hardware-configuration.nix     # Hardware (edit UUIDs!)
│   ├── home.nix                       # User config
│   └── system-modules/                # System modules
├── modules/
│   ├── nixos/                         # System-level modules
│   └── home-manager/                  # User-level modules
└── assets/                            # Wallpapers, icons
```

## License

MIT
