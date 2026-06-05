{ lib, config, pkgs, ... }:

let
  cfg = config.common.cli-tools;
in
{
  options.common.cli-tools.enable = lib.mkEnableOption "Enable common cli tools";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      tree
      bat
      lsd
      yazi
      htop
      btop
      killall
      gh
      wget
      curl
      zip
      unzip
      ffmpeg
      wl-clipboard
      fzf
      ripgrep
      fd
      jq
      tldr
      neofetch
      netbird
      opencode
      kubectl
      k9s
      kubectx
    ];
  };
}
