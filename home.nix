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
     command = "fish";
   };
  };
  
  programs.git = {
   enable = true;
   settings.user = {
     name  = "BuneSakk";
     email = "arnavsin0511@gmail.com";
    };
  };

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
        set fish_greeting
        starship init fish | source
      '';
    shellAliases = {
      rebuild = "sudo nixos-rebuild switch";
      edit = "sudo -E hx";
      update = "sudo nix flake update --flake /etc/nixos/ && nix-channel --update && sudo nixos-rebuild switch";
      
    };
  };

     
  home.packages = with pkgs; [
    helix
    btop
    starship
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
