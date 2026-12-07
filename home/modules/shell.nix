{ lib, ... }:

{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      add_newline = false;
      scan_timeout = 10;
      format = lib.concatStrings [
        "$username"
        "$directory"
        "$git_branch"
        "$rust"
        "$cargo"
        "$nix_shell"
        "$python"
        "$character"
      ];
      character = {
        success_symbol = "[ ](bold yellow)";
        error_symbol = "[󰩏 ](bold red)";
      };
      directory = {
        home_symbol = "🏯 in HOME -";
        truncation_length = 1;
      };
    };
  };

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    enableCompletion = true;
    syntaxHighlighting.enable = true;
    initContent = builtins.readFile ./utils.sh;
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };
}
