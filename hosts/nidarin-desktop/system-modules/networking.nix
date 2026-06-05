{ config, ... }:

{
  networking = {
    hostName = "nidarin-desktop";
    networkmanager.enable = true;
    firewall = {
      enable = true;
      allowPing = true;
    };
  };
}
