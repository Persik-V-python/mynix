{ lib, config, ... }:

let
  cfg = config.wlogout;
in
{
  options.wlogout.enable = lib.mkEnableOption "Enable wlogout";

  config = lib.mkIf cfg.enable {
    programs.wlogout = {
      enable = true;
      layout = [
        { label = "shutdown"; action = "systemctl poweroff"; text = "Shutdown"; keybind = "s"; }
        { label = "reboot"; action = "systemctl reboot"; text = "Reboot"; keybind = "r"; }
        { label = "suspend"; action = "systemctl suspend"; text = "Suspend"; keybind = "u"; }
        { label = "lock"; action = "hyprlock"; text = "Lock"; keybind = "e"; }
        { label = "hibernate"; action = "systemctl hibernate"; text = "Hibernate"; keybind = "h"; }
      ];
      style = ''
        @define-color foreground #D2DADD;
        @define-color color1 #323844;
        @define-color color3 #555453;
        * {
          font-family: "CaskaydiaCove Nerd Font";
          box-shadow: none;
        }
        window { background: none; }
        button {
          color: @foreground;
          font-size: 26px;
          margin: 120px 0px;
          background-repeat: no-repeat;
          background-position: center;
          background-size: 20%;
          background-color: @color1;
          opacity: 0.8;
          border: none;
          border-radius: 0px;
          transition: 0.15s ease-in-out all;
        }
        button:focus {
          background-size: 25%;
          background-color: @color3;
        }
        button:hover {
          background-size: 35%;
          background-color: @color3;
          margin: 75px 0px;
          border-radius: 50px;
        }
        #shutdown { border-radius: 50px 0px 0px 50px; }
        #shutdown:hover { border-radius: 50px; }
        #hibernate { border-radius: 0px 50px 50px 0px; }
        #hibernate:hover { border-radius: 50px; }
      '';
    };
  };
}
