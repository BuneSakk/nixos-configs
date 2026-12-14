{pkgs, ...}:

{

  programs.starship.enableFishIntegration = true;
  
  home.packages = [ 
  pkgs.starship 
];
}
