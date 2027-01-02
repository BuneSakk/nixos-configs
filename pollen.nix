{
  pkgs,
  pollen,
  ...
}: let
  packages = pollen.packages.${pkgs.stdenv.hostPlatform.system};
in {
  programs.umbriel = {
    enable = true;
    package = packages.umbriel;
    portalPackage = packages.xdg-desktop-portal-umbriel;
  };

  environment.systemPackages = [
    packages.pollen-session
    packages.pollen-desktop
    packages.pollen-settings
    packages.pollen-greeter # Lock screen
    packages.luciole
    packages.pollen-calc
  ];

  services.displayManager.sessionPackages = [packages.pollen-session];
  systemd.packages = [packages.pollen-session];

  xdg.portal.configPackages = [packages.pollen-session];
  xdg.portal.extraPortals = [
    packages.pollen-desktop
    packages.luciole
  ];

  services.udisks2.enable = true; # USB drives in Luciole
}
