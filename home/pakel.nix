{
  pkgs,
  ...
}:

{

  imports = [
    ./modules/git.nix
    ./modules/shell.nix
    ./modules/codium.nix
    ./modules/eza.nix
    ./modules/lazyvim.nix
    ./modules/foot.nix
    ./modules/desktop.nix
  ];

  home = {
    username = "pakel";
    homeDirectory = "/home/pakel";
    packages = with pkgs; [
      ripgrep
      fzf
      htop
      brave
      discord
      obsidian
    ];
  };
  # Jangan ubah nilai ini setelah instalasi pertama
  home.stateVersion = "26.05";
}
