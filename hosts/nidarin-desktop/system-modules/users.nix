{ config, pkgs, ... }:

{
  users.users.nidarin = {
    isNormalUser = true;
    description = "nidarin";
    extraGroups = [ "networkmanager" "wheel" "libvirtd" "vboxusers" ];
    shell = pkgs.zsh;
    packages = with pkgs; [];
  };

  nix.settings.trusted-users = [ "root" "nidarin" ];
}
