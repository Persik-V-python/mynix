{ lib, config, pkgs, inputs, ... }:

let
  cfg = config.common.home-programs;
in
{
  imports = [ inputs.nix-flatpak.homeManagerModules.nix-flatpak ];

  options.common.home-programs.enable = lib.mkEnableOption "Enable common programs";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      obsidian
      discord
      gimp3
      qimgv
      pavucontrol
      bitwarden-desktop
      blueman
      obs-studio
      easyeffects
      piper
      glow
      feishin
      pika-backup
      papers
      gnome-disk-utility
      kdePackages.filelight
      netbird-ui
    ];
  };
}
