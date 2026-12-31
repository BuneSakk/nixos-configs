{pkgs, inputs, ...}:

{
  home.packages = with pkgs; [
    helix
    fd
    fzf
    btop
    dwt1-shell-color-scripts
    vscode
    bat
    nixd
    eza
    nil 
    papers
    showtime
    loupe
  ];
}
