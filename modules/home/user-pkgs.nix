{
  pkgs,
  inputs,
  ...
}: {
  home.packages = with pkgs; [
    fd
    fzf
    sonora
    btop
    dwt1-shell-color-scripts
    vscode
    bat
    nixd
    gpu-screen-recorder
    alejandra
    inputs.nix-index-database.packages.${pkgs.stdenv.hostPlatform.system}.comma-with-db
    eza
    papers
    showtime
    loupe
  ];
}
