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
      "server"
    ];
    extraModules = [ hostModules ];
  };
in
{
  nixos.configurations.server = mkHost "x86_64-linux";
  nixos.configurations.server-aarch64 = mkHost "aarch64-linux";
}
