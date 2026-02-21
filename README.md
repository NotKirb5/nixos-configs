# NixOS Configuration

This is a complete NixOS configuration that replicates your Arch Linux setup, including all your dotfiles.

## Structure

```
nix-configs/
├── flake.nix                    # Main flake - entry point
├── README.md                    # This file
├── hosts/
│   └── osage-nixos/
│       ├── default.nix              # System config (boot, network, drivers)
│       └── hardware-configuration.nix  # Hardware-specific (template)
├── home/
│   ├── default.nix                  # Main home config
│   ├── dotfiles/                    # YOUR DOTFILES (migrated from ~/.config)
│   │   ├── cava/                    # Audio visualizer config
│   │   ├── eww/                     # Widget configs + scripts
│   │   ├── fastfetch/               # System info display config
│   │   ├── hypr/                    # Hyprland + Hypridle + Hyprlock configs
│   │   ├── kitty/                   # Kitty terminal themes
│   │   ├── mpd/                     # MPD (Music Player Daemon) config
│   │   ├── rofi/                    # App launcher themes
│   │   ├── rmpc/                    # RMPC (MPD client) config + themes
│   │   ├── swaync/                  # Notification daemon config
│   │   └── wallust/                 # Wallpaper color scheme generator
│   ├── programs/
│   │   ├── default.nix
│   │   ├── fastfetch.nix            # Fastfetch config
│   │   ├── git.nix                  # Git + gh CLI config
│   │   ├── kitty.nix                # Kitty terminal config
│   │   ├── nvim.nix                 # Neovim config
│   │   └── zsh.nix                  # Zsh + Oh-My-Zsh config
│   ├── services/
│   │   ├── default.nix
│   │   ├── cava.nix                 # Audio visualizer
│   │   ├── eww.nix                  # Widget daemon
│   │   ├── mpd.nix                  # Music Player Daemon + RMPC
│   │   ├── swaync.nix               # Notifications
│   │   └── wallust.nix              # Color schemes
│   └── desktop/
│       ├── default.nix
│       ├── gtk.nix                  # GTK/Qt theming
│       ├── hyprland.nix             # Window manager
│       └── rofi.nix                 # App launcher
└── modules/
    └── system/
        └── default.nix
```

## Installation

### 1. Install NixOS

1. Download NixOS ISO and boot into it
2. Follow the [NixOS installation guide](https://nixos.org/manual/nixos/stable/#sec-installation)
3. When you get to `nixos-generate-config`, stop there

### 2. Clone This Repo

```bash
# After installing NixOS and setting up your user
# Login as your user (boykisser)
cd ~
git clone <this-repo-url> nix-configs
cd nix-configs
```

### 3. Generate Hardware Config

```bash
# Generate hardware-specific configuration
sudo nixos-generate-config --show-hardware-config > ~/nix-configs/hosts/osage-nixos/hardware-configuration.nix
```

### 4. Review & Edit

Important things to check:

1. **hardware-configuration.nix**: Verify disk UUIDs match your system partitions
2. **hosts/osage-nixos/default.nix**: 
   - Adjust timezone if needed (currently `America/New_York`)
   - Verify username is correct (currently `boykisser`)
3. **home/dotfiles/**: Your dotfiles are already migrated! They will be automatically linked to `~/.config/`

### 5. First Build

```bash
# Build and activate the configuration
sudo nixos-rebuild switch --flake ~/nix-configs#osage-nixos
```

This will:
- Install all your packages
- Copy/link all your dotfiles to `~/.config/`
- Set up Hyprland, Zsh, Kitty, MPD, and all your tools

## Post-Install

Your dotfiles are now managed by Nix! After the first build, you should see:
- `~/.config/hypr/` → linked to your configs
- `~/.config/kitty/` → linked to your configs
- `~/.config/eww/` → linked to your configs
- `~/.config/rofi/` → linked to your configs
- `~/.config/swaync/` → linked to your configs
- `~/.config/cava/` → linked to your configs
- `~/.config/fastfetch/` → linked to your configs
- `~/.config/wallust/` → linked to your configs
- `~/.config/rmpc/` → linked to your configs
- `~/.mpd/` → MPD config and database

## Daily Use

### Update System
```bash
nix-update  # Upgrades nixpkgs and rebuilds
```

### Apply Config Changes
```bash
nix-switch  # Rebuilds with current flake
```

### Edit Dotfiles

**Option 1: Edit in the repo (Recommended)**
```bash
cd ~/nix-configs
# Edit files in home/dotfiles/
nix-switch  # Rebuild to apply changes
```

**Option 2: Edit in ~/.config (for quick testing)**
```bash
# Edit directly in ~/.config/hypr/hyprland.conf
# Then copy changes back to the repo:
cp ~/.config/hypr/hyprland.conf ~/nix-configs/home/dotfiles/hypr/
```

### Add New Packages

Edit `home/default.nix` and add to the `home.packages` list:
```nix
home.packages = with pkgs; [
  # ... existing packages
  my-new-package
];
```

Then run `nix-switch`.

### Collect Garbage (free disk space)
```bash
sudo nix-collect-garbage -d
```

## What's Included

### System Level (NixOS)
- Intel Iris Xe graphics drivers (i915)
- Pipewire audio (with ALSA, Pulse, JACK support)
- Bluetooth support (blueman)
- Printing support (CUPS + Avahi)
- SSD trim
- Zsh as default shell
- Hyprland window manager

### User Level (Home Manager)

| Category | Configs | Packages |
|----------|---------|----------|
| **Desktop** | Hyprland, Hypridle, Hyprlock | swww, grimblast, wl-clipboard, wallust |
| **Widgets** | Eww (bar, scripts, widgets) | eww |
| **Notifications** | Swaync | swaynotificationcenter |
| **Terminal** | Kitty (pastel theme) | kitty |
| **Shell** | Zsh + Oh-My-Zsh (comfyline) | zsh, oh-my-zsh, zsh-autosuggestions |
| **Launcher** | Rofi | rofi-wayland |
| **Editor** | Neovim (LazyVim) | neovim |
| **Git** | Git config, gh CLI | git, gh, delta |
| **Info** | Fastfetch (custom ascii) | fastfetch |
| **Audio Viz** | Cava | cava |
| **Music** | MPD, RMPC | mpd, rmpc, cmus |
| **Apps** | - | Firefox, Discord, OBS, Krita, Godot, VS Code |

## Music Setup (MPD + RMPC)

Your MPD configuration is fully migrated:
- **MPD config**: `home/dotfiles/mpd/mpd.conf`
- **RMPC config**: `home/dotfiles/rmpc/config.ron`
- **RMPC theme**: `home/dotfiles/rmpc/theme.ron`

MPD will run as a user service and be available on `127.0.0.1:6600`.

To use RMPC:
```bash
rmpc  # Launches the terminal MPD client
```

## Troubleshooting

### Build Errors
```bash
# Check for syntax errors
nix flake check ~/nix-configs

# Rebuild with verbose output
sudo nixos-rebuild switch --flake ~/nix-configs#osage-nixos --show-trace
```

### Dotfiles Not Appearing
```bash
# Check if files are linked
ls -la ~/.config/hypr

# Should show: ~/.config/hypr -> /nix/store/...-home-manager-files/.config/hypr
```

### Reverting Changes
Nix keeps previous generations! If something breaks:
```bash
# List generations
sudo nix-env --list-generations --profile /nix/var/nix/profiles/system

# Boot into previous generation from bootloader (hold Shift during boot)

# Or rollback from command line
sudo nixos-rebuild switch --rollback
```

### Permission Issues with Scripts
Some scripts in `home/dotfiles/hypr/scripts/` or `home/dotfiles/eww/scripts/` may need executable permissions:
```bash
# After building, make scripts executable
chmod +x ~/.config/hypr/scripts/*.sh
chmod +x ~/.config/eww/scripts/*.sh
```

## Updating Dotfiles

To update your dotfiles in the repo after making changes:

```bash
# If you edited in ~/.config directly
cp -r ~/.config/hypr/* ~/nix-configs/home/dotfiles/hypr/
cd ~/nix-configs
git add .
git commit -m "Update hyprland config"
```

## Resources

- [NixOS Manual](https://nixos.org/manual/nixos/stable/)
- [Home Manager Manual](https://nix-community.github.io/home-manager/)
- [NixOS Packages](https://search.nixos.org/packages)
- [NixOS Options](https://search.nixos.org/options)
- [Home Manager Options](https://nix-community.github.io/home-manager/options.html)
