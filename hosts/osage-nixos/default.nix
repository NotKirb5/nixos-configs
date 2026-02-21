{ config, pkgs, lib, inputs, username, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ../../modules/system
  ];

  # Boot configuration
  boot = {
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
    
    # Enable kernel modules for Intel graphics
    initrd.kernelModules = [ "i915" ];
    kernelModules = [ "kvm-intel" ];
    
    # Plymouth for boot animation (optional but nice)
    plymouth.enable = true;
  };

  # Hostname
  networking.hostName = "osage-nixos";
  networking.networkmanager.enable = true;

  # Time zone and locale
  time.timeZone = "America/New_York";  # Adjust as needed
  i18n.defaultLocale = "en_US.UTF-8";

  # Console keymap
  console.keyMap = "us";

  # User account
  users.users.${username} = {
    isNormalUser = true;
    description = "Iris";
    extraGroups = [ "networkmanager" "wheel" "video" "audio" "docker" "libvirtd" ];
    shell = pkgs.zsh;
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Nix settings
  nix = {
    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      auto-optimise-store = true;
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
  };

  # Intel graphics
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      intel-media-driver
      vaapiIntel
      vaapiVdpau
      libvdpau-va-gl
    ];
  };

  # Pipewire for audio
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };

  # Bluetooth
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  services.blueman.enable = true;

  # Printing
  services.printing.enable = true;
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  # SSD optimization
  services.fstrim.enable = true;

  # Enable flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # System packages
  environment.systemPackages = with pkgs; [
    # System utilities
    git
    wget
    curl
    neovim
    fastfetch
    htop
    btop
    
    # Archives
    unzip
    p7zip
    
    # Hardware tools
    pciutils
    usbutils
    
    # File systems
    ntfs3g
    exfat
  ];

  # Enable zsh system-wide
  programs.zsh.enable = true;

  # Enable hyprland
  programs.hyprland = {
    enable = true;
    # package = inputs.hyprland.packages.${pkgs.system}.hyprland;
  };

  # Enable dconf for GTK settings
  programs.dconf.enable = true;

  # XDG portal for screensharing
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "*";
  };

  # Polkit agent for authentication dialogs
  security.polkit.enable = true;
  systemd.user.services.hyprpolkitagent = {
    description = "Hyprland PolicyKit Agent";
    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.libsForQt5.polkit-kde-agent}/libexec/polkit-kde-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };

  # Tailscale VPN
  services.tailscale = {
    enable = true;
    # Enable if you want to use this machine as an exit node or subnet router
    useRoutingFeatures = "client";
  };

  # Firewall
  networking.firewall.enable = true;
  # Tailscale manages its own firewall rules, but you may want to open the port
  networking.firewall.trustedInterfaces = [ "tailscale0" ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken.
  system.stateVersion = "25.05"; # Did you read the comment?
}
