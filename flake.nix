{
  description = "project golden paths ✨";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs/25.05";
    systems.url = "github:nix-systems/default";
    treefmt-nix = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:numtide/treefmt-nix";
    };
  };

  outputs =
    inputs@{
      flake-parts,
      self,
      systems,
      treefmt-nix,
      ...
    }:
    (flake-parts.lib.mkFlake { inherit inputs; } {
      flake = {
        templates = import ./templates.nix;
      };
      perSystem =
        { pkgs, ... }:
        let
          treefmt = treefmt-nix.lib.evalModule pkgs ./treefmt.nix;
        in
        {
          checks = {
            formatting = treefmt.config.build.check self;
          };

          devShells.default = import ./shell.nix { inherit pkgs; };

          formatter = treefmt.config.build.wrapper;
        };
      systems = import systems;
    });
}
