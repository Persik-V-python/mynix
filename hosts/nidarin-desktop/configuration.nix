{ pkgs, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./system-modules
    ../../modules/nixos
    inputs.home-manager.nixosModules.default
  ];

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    substituters = [
      "https://hyprland.cachix.org"
      "https://nix-community.cachix.org"
      "https://cache.nixos.org/"
    ];
    trusted-substituters = [
      "https://hyprland.cachix.org"
      "https://nix-community.cachix.org"
      "https://cache.nixos.org/"
    ];
    trusted-public-keys = [
      "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };

  home-manager = {
    extraSpecialArgs = { inherit inputs; };
    useGlobalPkgs = true;
    users.nidarin = {
      imports = [
        ./home.nix
      ];
    };
    backupFileExtension = "backup";
  };

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/home/nidarin/nixos-config/mynix";
  };

  services.flatpak = {
    enable = true;
    update.auto = {
      enable = true;
      onCalendar = "weekly";
    };
  };

  services.dbus.packages = with pkgs; [ dconf ];

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      libvdpau-va-gl
    ];
  };

  environment.sessionVariables = {
    XDG_SESSION_TYPE = "wayland";
    XDG_CURRENT_DESKTOP = "Hyprland";
    WLR_NO_HARDWARE_CURSORS = "1";
    NIXOS_OZONE_WL = "1";
    LIBVA_DRIVER_NAME = "nvidia";
    GBM_BACKEND = "nvidia-drm";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
  };

  nixpkgs.config.allowUnfree = true;

  services = {
    usbmuxd.enable = true;
    upower.enable = true;
  };

  environment.systemPackages = with pkgs; [
    nano
    wget
    curl
    git
    home-manager
    starship
    nix-prefetch
    nix-prefetch-github
    exfatprogs
  ];

  nvidia.enable = true;
  sddm.enable = true;
  bootloader = {
    enable = true;
    multiBootSupport = true;
  };

  programs.hyprland.enable = true;
  programs.zsh.enable = true;
  environment.pathsToLink = [ "/share/zsh" ];

  services.openssh.enable = true;

  system.stateVersion = "25.11";
}
