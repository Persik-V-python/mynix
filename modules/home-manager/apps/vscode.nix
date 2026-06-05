{ lib, config, pkgs, ... }:

let
  cfg = config.vscode;
in
{
  options.vscode.enable = lib.mkEnableOption "Enable VS Code";

  config = lib.mkIf cfg.enable {
    programs.vscode = {
      enable = true;
      package = pkgs.vscode;
      extensions = with pkgs.vscode-extensions; [
        bbenoist.nix
        ms-python.python
        ms-python.vscode-pylance
        rust-lang.rust-analyzer
        esbenp.prettier-vscode
        dbaeumer.vscode-eslint
        bradlc.vscode-tailwindcss
        github.copilot
        github.copilot-chat
        catppuccin.catppuccin-vsc
        pkief.material-icon-theme
      ];
      userSettings = {
        "editor.fontSize" = 14;
        "editor.fontFamily" = "'CaskaydiaCove Nerd Font', 'monospace', monospace";
        "editor.tabSize" = 2;
        "editor.insertSpaces" = true;
        "editor.formatOnSave" = true;
        "editor.minimap.enabled" = false;
        "editor.wordWrap" = "on";
        "workbench.colorTheme" = "Catppuccin Mocha";
        "workbench.iconTheme" = "material-icon-theme";
        "terminal.integrated.fontFamily" = "'CaskaydiaCove Nerd Font'";
        "git.enableSmartCommit" = true;
        "git.confirmSync" = false;
        "explorer.confirmDelete" = false;
        "explorer.confirmDragAndDrop" = false;
        "files.autoSave" = "afterDelay";
        "files.autoSaveDelay" = 1000;
      };
    };
  };
}
