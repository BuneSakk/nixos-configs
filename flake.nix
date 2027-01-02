{
  description = "zis is a feelake.";
  outputs = {self, ...} @ args: let
    inputs = (import ./.tack) {overrides = args.tackOverrides or {};};
  in {
    templates = {
      rust = {
        description = "This guy right here, is a rust devshell template.";
        path = ./templates/rust;
      };
    };
    nixosConfigurations.komrade = inputs.nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {inherit inputs;};
      specialArgs.pollen = (import ./.tack).pollen;
      modules = [
        ./host/laptop/configuration.nix
        inputs.home-manager.nixosModules.default
        ./pollen.nix
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            extraSpecialArgs = {inherit inputs;};
            users.arnav = ./host/laptop/home.nix;
          };
        }
      ];
    };
  };
}
