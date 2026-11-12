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
 
  
  home.packages = with pkgs; [
    btop
    nautilus
    bat
    xdg-desktop-portal-gnome
    xdg-desktop-portal
    evince
    showtime
    loupe
  ];

 }
