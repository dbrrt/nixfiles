{
  description = "Curated NixOS recipes";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs =
    inputs:
    let
      findModulesList = import ./lib/find-modules-list.nix { inherit (inputs.nixpkgs) lib; };
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "aarch64-linux"
        "x86_64-linux"
      ];
      imports = builtins.concatMap findModulesList [
        ./modules
        ./profiles
        ./hosts
      ];
    };
}
