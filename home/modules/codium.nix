{ pkgs, ... }:

{
  programs.vscodium = {
    enable = true;
    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        jnoortheen.nix-ide        
        esbenp.prettier-vscode     
        vscodevim.vim
        rust-lang.rust-analyzer
        pkief.material-icon-theme
      ];

      userSettings = {
        "workbench.activityBar.compact" = true;
        "workbench.activityBar.location" = "top";
        "workbench.iconTheme" = "material-icon-theme";

        "editor.fontFamily" = "CaskaydiaCove Nerd Font";
        "editor.fontWeight" = "bold";
        "editor.wordWrap" = "on";
        "editor.lineNumbers" = "relative";

        "breadcrumbs.enabled" = false;
        "editor.minimap.enabled" = false;
        "editor.stickyScroll.enabled" = false;
      };
    };
  };
}