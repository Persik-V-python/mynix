{ lib, config, pkgs, ... }:

let
  cfg = config.fastfetch;
  nord9 = "#81A1C1";
  nord10 = "#5E81AC";
  nord11 = "#BF616A";
  nord13 = "#EBCB8B";
  nord14 = "#A3BE8C";
in
{
  options.fastfetch.enable = lib.mkEnableOption "Enable fastfetch";

  config = lib.mkIf cfg.enable {
    programs.fastfetch = {
      enable = true;
      package = pkgs.fastfetch;
      settings = {
        logo = {
          source = "nixos";
          height = 15;
          width = 30;
          padding = {
            top = 10;
            left = 3;
          };
        };
        modules = [
          "break"
          { type = "custom"; format = "┌──────────────────────Hardware──────────────────────┐"; }
          { type = "host"; key = "PC"; keyColor = nord14; }
          { type = "cpu"; key = "│ ├CPU"; showPeCoreCount = true; keyColor = nord14; }
          { type = "gpu"; key = "│ ├GPU"; keyColor = nord14; }
          { type = "memory"; key = "│ ├RAM"; keyColor = nord14; }
          { type = "disk"; key = "│ ├Disk"; keyColor = nord14; }
          { type = "display"; key = "└ └Display"; keyColor = nord14; }
          { type = "custom"; format = "└────────────────────────────────────────────────────┘"; }
          "break"
          { type = "custom"; format = "┌──────────────────────Software──────────────────────┐"; }
          { type = "os"; key = "OS"; keyColor = nord13; }
          { type = "kernel"; key = "│ ├Kernel"; keyColor = nord13; }
          { type = "packages"; key = "└ └Packages"; keyColor = nord13; }
          "break"
          { type = "de"; key = "DE"; keyColor = nord9; }
          { type = "wm"; key = "WM"; keyColor = nord9; }
          { type = "terminal"; key = "│ ├Terminal"; keyColor = nord9; }
          { type = "shell"; key = "└ └Shell"; keyColor = nord9; }
          { type = "custom"; format = "└────────────────────────────────────────────────────┘"; }
          "break"
          { type = "uptime"; key = "Uptime"; keyColor = nord11; }
          "break"
        ];
      };
    };
  };
}
