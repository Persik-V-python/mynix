{ lib, config, inputs, pkgs, ... }:

let
  cfg = config.zen-browser;
in
{
  imports = [ inputs.zen-browser.homeModules.twilight ];

  options.zen-browser.enable = lib.mkEnableOption "Enable zen browser";

  config = lib.mkIf cfg.enable {
    programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;
      languagePacks = [ "en-US" "ru" ];

      profiles = {
        nidarin = {
          name = "nidarin";
          containersForce = true;
          containers = {
            Personal = {
              color = "green";
              icon = "fingerprint";
              id = 1;
            };
            Work = {
              color = "blue";
              icon = "briefcase";
              id = 2;
            };
          };
          bookmarks = {
            force = true;
            settings = [
              {
                name = "NixOS";
                url = "https://nixos.org/";
              }
              {
                name = "NixOS Wiki";
                url = "https://wiki.nixos.org/";
              }
              {
                name = "Home Manager";
                url = "https://github.com/nix-community/home-manager";
              }
            ];
          };
          extensions = {
            force = true;
            packages = with inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}; [
              darkreader
              ublock-origin
              sponsorblock
              bitwarden
              vimium
            ];
          };
          search = {
            force = true;
            default = "duckduckgo";
            engines = {
              "Nix Packages" = {
                urls = [{
                  template = "https://search.nixos.org/packages";
                  params = [
                    { name = "type"; value = "packages"; }
                    { name = "query"; value = "{searchTerms}"; }
                  ];
                }];
                icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
                definedAliases = [ "@np" ];
              };
            };
          };
        };
      };

      policies = {
        AutofillAddressEnabled = true;
        AutofillCreditCardEnabled = false;
        DisableAppUpdate = true;
        DisableFeedbackCommands = true;
        DisableFirefoxStudies = true;
        DisablePocket = true;
        DisableTelemetry = true;
        DontCheckDefaultBrowser = true;
        OfferToSaveLogins = false;
        EnableTrackingProtection = {
          Value = true;
          Locked = true;
          Cryptomining = true;
          Fingerprinting = true;
        };
      };
    };
  };
}
