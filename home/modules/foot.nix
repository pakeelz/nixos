{ _, ... }:

{
  programs.foot = {
    enable = true;
    settings = {
      main = {
        dpi-aware = "yes";
        font = "CaskaydiaCove Nerd Font:size=12";
        term = "xterm-256color";
        initial-window-size-pixels = "1200x800";
      };
      mouse = {
        hide-when-typing = "yes";
      };
    };
  };

  programs.kitty = {
    enable = true;
    font = {
      name = "CaskaydiaCove Nerd Font";
      size = 12;
    };
    settings = {
      background_opacity = 0.8;
    };
    themeFile = "Espresso";
  };
}
