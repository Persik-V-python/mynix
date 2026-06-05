{ lib, config, pkgs, ... }:

let
  cfg = config.nano;
in
{
  options.nano.enable = lib.mkEnableOption "Enable nano editor";

  config = lib.mkIf cfg.enable {
    programs.nano = {
      enable = true;
      nanorc = ''
        set linenumbers
        set tabsize 2
        set tabstospaces
        set autoindent
        set mouse
        set smooth
        set titlecolor white,blue
        set linenumbercolor cyan
        set numbercolor cyan
        set selectedcolor white,green
        set statuscolor white,blue
        set errorcolor white,red
        set spotlightcolor black,lightyellow
        set minicolor white,black
        set promptcolor black,yellow
        set keycolor cyan
        set functioncolor green
      '';
    };

    home.packages = with pkgs; [
      nano
    ];
  };
}
