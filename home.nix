{ config, pkgs, ... }:

 {
   home.username = "arnav";
   home.homeDirectory = "/home/arnav";
   home.stateVersion = "26.05";

   programs.bash = {
     enable = true;
     shellAliases = {
       rebuild = "sudo nixos-rebuild switch";
     };
   };
 
  programs.ghostty = {
   enable = true;
   settings = {
     font-family = "Maple Mono NF";
     font-size = 12;
     background-opacity = 0.8;
   };
  };
  
    
  home.packages = with pkgs; [
    btop
    sushi
    nautilus
    bat 
    xdg-desktop-portal-gnome
    xdg-desktop-portal
    papers
    showtime
    loupe
  ];

 }
