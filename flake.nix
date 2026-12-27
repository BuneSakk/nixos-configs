{
  outputs = { self, nixpkgs, home-manager, ... } @ args:
    let inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
   in  {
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
