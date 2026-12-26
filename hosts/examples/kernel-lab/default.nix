{ findModulesList, ... }:
let
  hostModules = {
    imports = findModulesList ./.;
  };
  mkHost = system: {
    inherit system;
    profiles = [
      "daily"
      "development"
      "kernel"
    ];
    extraModules = [ hostModules ];
  };
in
{
  nixos.configurations.kernel-lab = mkHost "x86_64-linux";
  nixos.configurations.kernel-lab-aarch64 = mkHost "aarch64-linux";
}
