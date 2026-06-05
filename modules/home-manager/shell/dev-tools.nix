{ lib, config, pkgs, ... }:

let
  cfg = config.common.dev-tools;
in
{
  options.common.dev-tools.enable = lib.mkEnableOption "Enable development tools";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      nodejs_22
      pnpm
      python3
      python3Packages.pip
      python3Packages.virtualenv
      gcc
      gnumake
      cmake
      rustup
      go
      docker
      docker-compose
      docker-buildx
      kubectl
      terraform
      postgresql
      sqlite
      redis
      insomnia
      dbeaver-bin
    ];
  };
}
