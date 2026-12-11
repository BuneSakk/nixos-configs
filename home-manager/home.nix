{ inputs, config, pkgs, ... }:

 {

   imports = [
     ../modules
   ];

   home.username = "arnav";
   home.homeDirectory = "/home/arnav";
   home.stateVersion = "26.05";


 

  home.packages = with pkgs; [
    helix
    btop
    dwt1-shell-color-scripts
    vscode
    starship
    devenv
    discord
    bat
    nixd
    eza
    nil 
    papers
    showtime
    loupe
  ];

 }
