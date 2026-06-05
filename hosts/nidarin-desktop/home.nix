{ pkgs, ... }:

{
  imports = [
    ../../modules/home-manager
  ];

  home = {
    username = "nidarin";
    homeDirectory = "/home/nidarin";
    stateVersion = "25.11";
  };

  home.packages = with pkgs; [
    dconf
  ];

  home.sessionVariables = {
    TERMINAL = "kitty";
    EDITOR = "nano";
    VISUAL = "nano";
    HYPRSHOT_DIR = "/home/nidarin/Screenshots";
  };

  kitty.enable = true;
  zsh.enable = true;
  starship.enable = true;
  fastfetch.enable = true;
  nano.enable = true;

  hyprland = {
    enable = true;
    terminal = "kitty";
    browser = "zen-browser";
    fileManager = "nemo";
    lockingProgram = "hyprlock";
    menu = "rofi -show drun";
    monitors = [
      "DP-1, 1920x1080@144Hz, 0x0, 1"
    ];
    programs-autostart = [
      "waybar"
      "swaync"
      "hyprpaper"
    ];
    environment-variables = [
      "XCURSOR_THEME, WhiteSur-cursors"
      "XCURSOR_SIZE, 24"
      "HYPRSHOT_DIR, /home/nidarin/Screenshots"
      "XDG_SESSION_TYPE, wayland"
      "XDG_CURRENT_DESKTOP, Hyprland"
      "XDG_SESSION_DESKTOP, Hyprland"
      "LIBVA_DRIVER_NAME, nvidia"
      "GBM_BACKEND, nvidia-drm"
      "__GLX_VENDOR_LIBRARY_NAME, nvidia"
      "NIXOS_OZONE_WL, 1"
      "WLR_NO_HARDWARE_CURSORS, 1"
    ];
  };

  waybar.enable = true;
  hyprpaper.enable = true;
  hyprlock.enable = true;
  styling.enable = true;
  rofi.enable = true;
  zen-browser.enable = true;
  mpv.enable = true;
  wlogout.enable = true;
  mime-apps.enable = true;
  nemo.enable = true;
  vscode.enable = true;
  
  common = {
    home-programs.enable = true;
    cli-tools.enable = true;
    dev-tools.enable = true;
  };

  xdg.portal.config.common.default = "*";
  programs.home-manager.enable = true;
}
