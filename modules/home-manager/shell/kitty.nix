{ lib, config, pkgs, ... }:

let
  cfg = config.kitty;
in
{
  options.kitty.enable = lib.mkEnableOption "Enable Kitty Terminal";

  config = lib.mkIf cfg.enable {
    programs.kitty = {
      enable = true;
      font = {
        package = pkgs.nerd-fonts.caskaydia-cove;
        name = "CaskaydiaCove Nerd Font Mono";
        size = 13;
      };
      shellIntegration.enableZshIntegration = true;
      themeFile = "SpaceGray";
      settings = {
        bold_font = "auto";
        italic_font = "auto";
        bold_italic_font = "auto";
        background_opacity = "0.85";
        enable_audio_bell = false;
        confirm_os_windows_close = false;
        copy_on_select = true;
        enable_scrollback = true;
        scrollback_lines = 10000;
      };
    };
  };
}
