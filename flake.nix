{
  description = "Shlok's development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    herdr.url = "github:herdrdev/herdr/v0.8.2";
  };

  outputs = { self, nixpkgs, home-manager, herdr, ... }:
  {
    homeConfigurations.ideapad =
      home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs {
          system = "x86_64-linux";
          config.allowUnfree = true;
        };

        extraSpecialArgs = { inherit herdr; };

        modules = [
          ./hosts/ideapad/home.nix
        ];
      };
  };
}
