{ lib, config, pkgs, ... }:

let
  cfg = config.sddm;
in
{
  options.sddm.enable = lib.mkEnableOption "Enable sddm";

  config = lib.mkIf cfg.enable {
    services.displayManager.sddm = {
      enable = true;
      wayland.enable = true;
      theme = "breeze";
    };
  };
}
