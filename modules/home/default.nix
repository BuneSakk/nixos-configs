{...}: {
  imports = [
    ./ghostty.nix
    ./helix.nix
    ./fish.nix
    ./git.nix
    # ./umbriel.nix  # Switched to pollen, so for now pulling umbriel from there.
    ./starship.nix
    ./direnv.nix
    ./user-pkgs.nix
  ];
}
