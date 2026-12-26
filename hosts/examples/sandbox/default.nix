{ findModulesList, ... }:
let
  hostModules = {
    imports = findModulesList ./.;
  };
  mkHost = system: {
    inherit system;
    profiles = [
      "nix"
      "base"
      "sandbox"
    ];
    extraModules = [ hostModules ];
  };
in
{
  nixos.configurations.sandbox = mkHost "x86_64-linux";
  nixos.configurations.sandbox-aarch64 = mkHost "aarch64-linux";
}
