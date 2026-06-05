{ lib, config, ... }:

let
  cfg = config.waybar;
in
{
  options.waybar.enable = lib.mkEnableOption "Enable waybar";

  config = lib.mkIf cfg.enable {
    programs.waybar = {
      enable = true;
      settings = {
        mainBar = {
          layer = "top";
          position = "top";
          height = 50;
          spacing = 0;
          modules-left = [ "custom/info" "cpu" "memory" ];
          modules-center = [ "hyprland/workspaces" ];
          modules-right = [ "network" "pulseaudio" "clock" "custom/lock" "custom/power" ];
          "custom/info" = {
            format = "     ";
            on-click = "sh -c '\${TERMINAL:-kitty} sh -c \"fastfetch; echo; read -p \\\"Press enter to exit...\\\"\"'";
          };
          "hyprland/workspaces" = {
            disable-scroll = false;
            all-outputs = true;
            format = "{icon}";
            on-click = "activate";
          };
          "custom/lock" = {
            format = "<span color='#dcdfe1'>    </span>";
            on-click = "hyprlock";
            tooltip = true;
          };
          "custom/power" = {
            format = "<span color='#FF4040'>    </span>";
            on-click = "wlogout -b 5 -r 1";
            tooltip = true;
          };
          network = {
            format-wifi = "<span color='#00FFFF'> 󰖩  </span>{essid} ";
            format-ethernet = "<span color='#7FFF00'>   </span>Wired ";
            format-disconnected = "<span color='#FF4040'>   </span>Disconnected ";
            interval = 1;
          };
          pulseaudio = {
            format = "<span color='#dcdfe1'>{icon} </span>{volume}% ";
            format-muted = "<span color='#dcdfe1'> 󰖁 </span>0% ";
            format-icons = {
              default = [ "<span color='#dcdfe1'>  </span>" "<span color='#dcdfe1'>  </span>" "<span color='#dcdfe1'>  </span>" ];
            };
            on-click-right = "pavucontrol";
            on-click = "pactl -- set-sink-mute 0 toggle";
            tooltip = true;
          };
          memory = {
            format = "<span color='#dcdfe1'>   </span>{used:0.1f}G/{total:0.1f}G ";
            tooltip = true;
          };
          cpu = {
            format = "<span color='#dcdfe1'>   </span>{usage}% ";
            tooltip = true;
          };
          clock = {
            interval = 1;
            format = "<span color='#dcdfe1'>  </span> {:%H:%M} ";
            tooltip = true;
            tooltip-format = "{:L%A %d/%m/%Y}";
          };
          tray = {
            icon-size = 17;
            spacing = 6;
          };
        };
      };
      style = ''
        * {
          font-family: "CaskaydiaCove Nerd Font", "Font Awesome 6 Free";
          font-weight: bold;
          font-size: 16px;
          color: #dcdfe1;
        }
        #waybar {
          background-color: rgba(0, 0, 0, 0);
          border: none;
          box-shadow: none;
        }
        #workspaces, #window, #tray {
          background-color: #323844;
          padding: 4px 6px;
          margin-top: 6px;
          margin-left: 6px;
          margin-right: 6px;
          border-radius: 10px;
          border-width: 0px;
        }
        #custom-info {
          font-size: 18px;
          color: #5178C4;
        }
        #clock, #custom-power, #memory {
          background-color: #323844;
          margin-top: 6px;
          margin-right: 6px;
          padding: 4px 2px;
          border-radius: 0 10px 10px 0;
          border-width: 0px;
        }
        #network, #custom-lock, #custom-info {
          background-color: #323844;
          margin-top: 6px;
          margin-left: 6px;
          padding: 4px 2px;
          border-radius: 10px 0 0 10px;
          border-width: 0px;
        }
        #pulseaudio, #memory, #cpu, #custom-info {
          background-color: #323844;
          margin-top: 6px;
          padding: 4px 2px;
          border-width: 0px;
        }
        #workspaces button:hover {
          background-color: rgba(97, 175, 239, 0.2);
          padding: 2px 8px;
          margin: 0 2px;
          border-radius: 10px;
        }
        #workspaces button.active {
          background-color: #151B27;
          color: #ffffff;
          padding: 2px 8px;
          margin: 0 2px;
          border-radius: 10px;
        }
        #workspaces button {
          background: transparent;
          border: none;
          color: #888888;
          padding: 2px 8px;
          margin: 0 2px;
          font-weight: bold;
        }
      '';
    };
  };
}
