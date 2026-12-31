{
  pkgs,
  inputs,
  ...
}: {
  home.packages = with pkgs; [
    helix
    fd
    fzf
    btop
    dwt1-shell-color-scripts
    vscode
    bat
    nixd
    alejandra
    inputs.nix-index-database.packages.${pkgs.stdenv.hostPlatform.system}.comma-with-db
    eza
    nil
    papers
    showtime
    loupe
  ];
}
