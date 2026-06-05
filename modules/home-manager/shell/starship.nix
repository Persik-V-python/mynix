{ lib, config, ... }:

let
  cfg = config.starship;
in
{
  options.starship.enable = lib.mkEnableOption "Enable starship";

  config = lib.mkIf cfg.enable {
    programs.starship = {
      enable = true;
      enableBashIntegration = false;
      settings = {
        format = "[](nord0)$os$username[@](bg:nord0 fg:nord4)$hostname[](bg:nord1 fg:nord0)$directory[](fg:nord1 bg:nord2)$git_branch$git_status[](fg:nord2 bg:nord3)$nodejs$python$rust$golang[ ](fg:nord3)$line_break$character";
        palette = "nord";
        palettes.nord = {
          nord0 = "#2E3440";
          nord1 = "#3B4252";
          nord2 = "#434C5E";
          nord3 = "#4C566A";
          nord4 = "#D8DEE9";
          nord5 = "#E5E9F0";
          nord6 = "#ECEFF4";
          nord7 = "#8FBCBB";
          nord8 = "#88C0D0";
          nord9 = "#81A1C1";
          nord10 = "#5E81AC";
          nord11 = "#BF616A";
          nord12 = "#D08770";
          nord13 = "#EBCB8B";
          nord14 = "#A2BE8A";
          nord15 = "#B48EAD";
        };
        os = {
          style = "bg:nord0 fg:nord10";
          disabled = false;
          symbols = {
            NixOS = "";
            Windows = "󰍲";
            Ubuntu = "󰕈";
            Arch = "󰣇";
            Macos = "";
            Linux = "󰌽";
          };
        };
        username = {
          show_always = true;
          style_user = "bg:nord0 fg:nord4";
          style_root = "bg:nord0 fg:nord4";
          format = "[$user]($style)";
        };
        hostname = {
          ssh_only = false;
          format = "[$hostname ]($style)";
          style = "bg:nord0 fg:nord4";
        };
        directory = {
          style = "bg:nord1 fg:nord4";
          format = "[ $path ]($style)";
          truncation_length = 3;
          truncation_symbol = "…/";
          substitutions = {
            "Documents" = "󰈙 ";
            "Downloads" = " ";
            "Music" = "󰝚 ";
            "Pictures" = " ";
            "Developer" = "󰲋 ";
          };
        };
        git_branch = {
          symbol = "";
          style = "bg:nord2 fg:nord4";
          format = "[ $symbol $branch ]($style)";
        };
        git_status = {
          style = "bg:nord2 fg:nord4";
          format = "[$all_status$ahead_behind ]($style)";
        };
        nodejs = {
          symbol = "";
          style = "bg:nord3 fg:nord4";
          format = "[ $symbol ($version) ]($style)";
        };
        python = {
          symbol = "";
          style = "bg:nord3 fg:nord4";
          format = "[ $symbol ($version) ]($style)";
        };
        rust = {
          symbol = "";
          style = "bg:nord3 fg:nord4";
          format = "[ $symbol ($version) ]($style)";
        };
        golang = {
          symbol = " ";
          style = "bg:nord3 fg:nord4";
          format = "[ $symbol ($version) ]($style)";
        };
        line_break.disabled = false;
        character = {
          disabled = false;
          success_symbol = "[](bold fg:nord14)";
          error_symbol = "[](bold fg:nord11)";
        };
      };
    };
  };
}
