{ inputs, config, pkgs, ... }:

 {

   imports = [
     ../home-modules
   ];

   home.username = "arnav";
   home.homeDirectory = "/home/arnav";
   home.stateVersion = "26.05";


 }
