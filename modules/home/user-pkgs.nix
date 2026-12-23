{pkgs, inputs, ...}:

{
  home.packages = with pkgs; [
    helix
    btop
    dwt1-shell-color-scripts
    vscode
    devenv
    discord
    inputs.ytm-rs.packages.${pkgs.stdenv.hostPlatform.system}.default
    bat
    nixd
    eza
    nil 
    papers
    showtime
    loupe
  ];
}
