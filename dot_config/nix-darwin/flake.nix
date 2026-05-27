{
  description = "Stephen Darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
    neovim-nightly.url = "github:nix-community/neovim-nightly-overlay";
  };

  outputs = inputs@{ self, nix-darwin, nixpkgs, nix-homebrew, neovim-nightly }: {
    darwinConfigurations."Stephens-MacBook-Pro-4" = nix-darwin.lib.darwinSystem {

      specialArgs = { inherit inputs; };

      modules = [
        ./modules/core.nix
        ./modules/packages.nix
        ./modules/fonts.nix
        ./modules/homebrew.nix

        nix-homebrew.darwinModules.nix-homebrew
        {
          nix-homebrew = {
            enable = true;
            enableRosetta = false;
            autoMigrate = true;
            user = "stephen";
          };

          nixpkgs.overlays = [
            neovim-nightly.overlays.default
          ];

        }
      ];
    };
  };
}
