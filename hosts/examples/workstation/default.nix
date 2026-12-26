{ findModulesList, ... }:
let
  hostModules = {
    imports = findModulesList ./.;
  };
  mkHost = system: {
    inherit system;
    profiles = [
      "daily"
      "gnome"
      "development"
    ];
    extraModules = [ hostModules ];
  };
in
{
  nixos.configurations.workstation = mkHost "x86_64-linux";
  nixos.configurations.workstation-aarch64 = mkHost "aarch64-linux";
}
