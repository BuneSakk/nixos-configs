{ inputs, config, pkgs, ... }:

{
  programs.ghostty = {
   enable = true;
   settings = {
     font-family = "Maple Mono NF";
     font-size = 12;
     command = "fish";
     theme = "~/.config/ghostty/themes/noctalia";
     # background-opacity = 0.8;
     confirm-close-surface = false;
   };
  };
}
