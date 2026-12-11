{
  description = "Home Manager configuration of ryuju";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      nix-darwin,
      ...
    }:
    let
      system = "aarch64-darwin";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      formatter.${system} = pkgs.nixfmt-tree;

      darwinConfigurations."RyujunoMacBook-Air" = nix-darwin.lib.darwinSystem {
        specialArgs = { inherit self; };
        modules = [
          ./modules/nix-darwin/configuration.nix
          home-manager.darwinModules.home-manager
        ];
      };

      packages.${system}.default = self.darwinConfigurations."RyujunoMacBook-Air".system;
    };
}
