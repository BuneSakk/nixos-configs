{pkgs, ...}: {
  xdg.configFile."starship.toml".source = ./../dotfiles/starship/starship.toml;
  programs.starship = {
    enable = true;
    enableFishIntegration = true;
  };
}
