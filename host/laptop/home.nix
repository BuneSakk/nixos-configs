{ inputs, config, pkgs, ... }:

 {

   imports = [
     ../../modules/home
   ];

   home.username = "arnav";
   home.homeDirectory = "/home/arnav";
   home.stateVersion = "26.05";
   home.overwriteBackup = true;
   home.backupFileExtension = null;

 }
