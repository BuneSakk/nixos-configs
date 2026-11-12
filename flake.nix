{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs"; # this line is optional, prevents downloading two versions of nixpkgs but disables cache
    };
  };
  outputs = { self, nixpkgs, home-manager, ... } @ inputs:
    {
      nixosConfigurations.komrade = nixpkgs.lib.nixosSystem { # replace <HOSTNAME> with your actual hostname
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./configuration.nix
          home-manager.nixosModules.default
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = { inherit inputs; }; #If you want access to inputs in your home.nix
              users.arnav = ./home.nix; # replace <USERNAME> with your actual username
            };
          }
        ];
      };
    };
}
