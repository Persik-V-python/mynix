{ lib, config, ... }:

let
  cfg = config.mime-apps;
in
{
  options.mime-apps.enable = lib.mkEnableOption "Enable mime-apps module";

  config = lib.mkIf cfg.enable {
    xdg = {
      mimeApps = {
        enable = true;
        defaultApplications = {
          "inode/directory" = [ "nemo.desktop" ];
          "application/x-gnome-saved-search" = [ "nemo.desktop" ];
          "text/*" = [ "nano.desktop" ];
          "text/plain" = [ "nano.desktop" ];
          "application/pdf" = [ "papers.desktop" ];
          "x-scheme-handler/https" = [ "zen-browser.desktop" ];
          "x-scheme-handler/http" = [ "zen-browser.desktop" ];
          "video/*" = [ "mpv.desktop" ];
          "image/*" = [ "qimgv.desktop" ];
          "image/png" = [ "qimgv.desktop" ];
          "image/jpeg" = [ "qimgv.desktop" ];
        };
      };
    };
  };
}
