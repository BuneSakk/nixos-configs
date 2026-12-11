{pkgs, ...}:

{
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
