{ lib, config, ... }:

let
  cfg = config.zsh;
in
{
  options.zsh.enable = lib.mkEnableOption "Enable zsh";

  config = lib.mkIf cfg.enable {
    programs.zsh = {
      enable = true;
      dotDir = "${config.xdg.configHome}/zsh";
      enableCompletion = true;
      autosuggestion.enable = true;
      autocd = true;
      shellAliases = {
        flake-update = "nix flake update";
        flake-check = "nix flake check";
        list-generations = "nixos-rebuild list-generations";
        size = "du -ah --max-depth=1 | sort -h";
        ip-show = "curl ifconfig.me";
        ls = "lsd";
        ll = "lsd -la";
        open = "xdg-open";
        fopen = "nemo";
        copy = "wl-copy";
        paste = "wl-paste";
        dup = "kitty &>/dev/null&";
        rebuild = "sudo nixos-rebuild switch --flake /home/nidarin/nixos-config/mynix#nidarin-desktop";
        rebuild-test = "sudo nixos-rebuild test --flake /home/nidarin/nixos-config/mynix#nidarin-desktop";
        k = "kubectl";
        kx = "kubectx";
        kn = "kubens";
        k9s = "k9s";
      };
      initContent = ''
        export XCURSOR_THEME=WhiteSur-cursors
        export XCURSOR_SIZE=24
        . "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh"
        eval "$(starship init zsh)"
      '';
    };
  };
}
