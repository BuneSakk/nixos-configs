{

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };


    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    ytm-rs.url = "github:grapedjuice/ytm-rs";
    umbriel.url = "github:noctalia-dev/umbriel/cachix";
    luciole.url = "github:noctalia-dev/luciole/cachix";

  };
  outputs = { self, nixpkgs, home-manager, ... } @ inputs:
    {
      templates = {
        rust = {
          description = "This guy right here, is a rust devshell template.";
          path = ./templates/rust;
        };
      };
      nixosConfigurations.komrade = nixpkgs.lib.nixosSystem { # replace <HOSTNAME> with your actual hostname
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./host/laptop/configuration.nix
          home-manager.nixosModules.default
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = { inherit inputs; }; #If you want access to inputs in your home.nix
              users.arnav = ./host/laptop/home.nix; # replace <USERNAME> with your actual username
            };
          }
        ];
      };
    };
}
