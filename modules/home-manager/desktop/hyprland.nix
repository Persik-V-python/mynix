{ lib, config, pkgs, ... }:

let
  cfg = config.hyprland;
in
{
  options.hyprland = {
    enable = lib.mkEnableOption "Enable hyprland";
    terminal = lib.mkOption { type = with lib.types; str; default = ""; };
    browser = lib.mkOption { type = with lib.types; str; default = ""; };
    fileManager = lib.mkOption { type = with lib.types; str; default = ""; };
    menu = lib.mkOption { type = with lib.types; str; default = ""; };
    lockingProgram = lib.mkOption { type = with lib.types; str; default = ""; };
    environment-variables = lib.mkOption { type = with lib.types; listOf str; default = []; };
    monitors = lib.mkOption { type = with lib.types; listOf str; default = []; };
    programs-autostart = lib.mkOption { type = with lib.types; listOf str; default = []; };
    workspaces-rules = lib.mkOption { type = with lib.types; listOf str; default = []; };
    gestures = lib.mkOption { type = with lib.types; listOf str; default = []; };
    plugins = lib.mkOption { type = with lib.types; listOf package; default = []; };
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      wayland
      xwayland
      rofi
      hyprshot
      jq
      grim
      slurp
      wl-clipboard
      brightnessctl
      hyprpicker
    ];

    wayland.windowManager.hyprland = {
      enable = true;
      package = null;
      configType = "hyprlang";
      plugins = cfg.plugins;
      settings = {
        monitor = cfg.monitors;
        workspace = cfg.workspaces-rules;
        gesture = cfg.gestures;

        "$terminal" = cfg.terminal;
        "$browser" = cfg.browser;
        "$fileManager" = cfg.fileManager;
        "$menu" = cfg.menu;
        "$lockingProgram" = cfg.lockingProgram;

        exec-once = cfg.programs-autostart;
        env = cfg.environment-variables;

        general = {
          gaps_in = 5;
          gaps_out = 20;
          border_size = 2;
          "col.active_border" = "rgb(9ca2ae)";
          "col.inactive_border" = "rgb(0e1420)";
          resize_on_border = false;
          allow_tearing = false;
          layout = "dwindle";
        };

        decoration = {
          rounding = 5;
          active_opacity = 1.0;
          inactive_opacity = 1.0;
          shadow = {
            enabled = true;
            range = 4;
            render_power = 3;
            color = "rgba(1a1a1aee)";
          };
          blur = {
            enabled = true;
            size = 3;
            passes = 1;
            vibrancy = 0.1696;
          };
        };

        animations = {
          enabled = "yes, please :)";
          bezier = [
            "easeOutQuint,0.23,1,0.32,1"
            "easeInOutCubic,0.65,0.05,0.36,1"
            "linear,0,0,1,1"
            "almostLinear,0.5,0.5,0.75,1.0"
            "quick,0.15,0,0.1,1"
          ];
          animation = [
            "global, 1, 10, default"
            "border, 1, 5.39, easeOutQuint"
            "windows, 1, 4.79, easeOutQuint"
            "windowsIn, 1, 4.1, easeOutQuint, popin 87%"
            "windowsOut, 1, 1.49, linear, popin 87%"
            "fadeIn, 1, 1.73, almostLinear"
            "fadeOut, 1, 1.46, almostLinear"
            "fade, 1, 3.03, quick"
            "layers, 1, 3.81, easeOutQuint"
            "layersIn, 1, 4, easeOutQuint, fade"
            "layersOut, 1, 1.5, linear, fade"
            "fadeLayersIn, 1, 1.79, almostLinear"
            "fadeLayersOut, 1, 1.39, almostLinear"
            "workspaces, 1, 1.94, almostLinear, fade"
            "workspacesIn, 1, 1.21, almostLinear, fade"
            "workspacesOut, 1, 1.94, almostLinear, fade"
          ];
        };

        dwindle.preserve_split = true;
        master.new_status = "master";

        misc = {
          force_default_wallpaper = 0;
          disable_hyprland_logo = true;
        };

        input = {
          kb_layout = "us,ru";
          kb_variant = ",";
          kb_options = "grp:caps_toggle,grp_led:caps";
          follow_mouse = 1;
          sensitivity = 0;
          touchpad.natural_scroll = true;
        };

        "$mainMod" = "SUPER";

        bindr = [
          "SUPER, SUPER_L, exec, $menu"
        ];

        bind = [
          "$mainMod, RETURN, exec, $terminal"
          "$mainMod, D, exec, $terminal"
          "$mainMod, E, exec, $fileManager"
          "$mainMod, G, exec, $browser"
          "$mainMod, C, killactive,"
          "$mainMod, F, fullscreen,"
          "$mainMod, P, pseudo, # dwindle"
          "$mainMod SHIFT, L, exec, $lockingProgram"
          ", PRINT, exec, hyprshot -m window"
          "shift, PRINT, exec, hyprshot -m region"
          "$mainMod, h, movefocus, l"
          "$mainMod, l, movefocus, r"
          "$mainMod, k, movefocus, u"
          "$mainMod, j, movefocus, d"
          "$mainMod, 1, workspace, 1"
          "$mainMod, 2, workspace, 2"
          "$mainMod, 3, workspace, 3"
          "$mainMod, 4, workspace, 4"
          "$mainMod, 5, workspace, 5"
          "$mainMod, 6, workspace, 6"
          "$mainMod, 7, workspace, 7"
          "$mainMod, 8, workspace, 8"
          "$mainMod, 9, workspace, 9"
          "$mainMod, 0, workspace, 10"
          "$mainMod SHIFT, 1, movetoworkspace, 1"
          "$mainMod SHIFT, 2, movetoworkspace, 2"
          "$mainMod SHIFT, 3, movetoworkspace, 3"
          "$mainMod SHIFT, 4, movetoworkspace, 4"
          "$mainMod SHIFT, 5, movetoworkspace, 5"
          "$mainMod SHIFT, 6, movetoworkspace, 6"
          "$mainMod SHIFT, 7, movetoworkspace, 7"
          "$mainMod SHIFT, 8, movetoworkspace, 8"
          "$mainMod SHIFT, 9, movetoworkspace, 9"
          "$mainMod SHIFT, 0, movetoworkspace, 10"
          "$mainMod, S, togglespecialworkspace, magic"
          "$mainMod SHIFT, S, movetoworkspace, special:magic"
          "$mainMod, mouse_down, workspace, e+1"
          "$mainMod, mouse_up, workspace, e-1"
        ];

        bindm = [
          "$mainMod, mouse:272, movewindow"
          "$mainMod, mouse:273, resizewindow"
        ];

        bindel = [
          ",XF86AudioRaiseVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%"
          ",XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%"
          ",XF86AudioMute, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
          ",XF86AudioMicMute, exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
          ",XF86MonBrightnessUp, exec, brightnessctl s 10%+"
          ",XF86MonBrightnessDown, exec, brightnessctl s 10%-"
        ];

        bindl = [
          ", XF86AudioNext, exec, playerctl next"
          ", XF86AudioPause, exec, playerctl play-pause"
          ", XF86AudioPlay, exec, playerctl play-pause"
          ", XF86AudioPrev, exec, playerctl previous"
        ];

        windowrule = [
          {
            name = "suppress-maximize-events";
            "match:class" = ".*";
            "suppress_event" = "maximize";
          }
          {
            name = "fix-xwayland-issues";
            "match:class" = "^$";
            "match:title" = "^$";
            "match:xwayland" = true;
            "match:float" = true;
            "match:fullscreen" = false;
            "match:pin" = false;
            "no_focus" = true;
          }
        ];
      };
    };
  };
}
