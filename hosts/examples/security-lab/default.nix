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
      "security"
      "sandbox"
    ];
    extraModules = [ hostModules ];
  };
in
{
  nixos.configurations.security-lab = mkHost "x86_64-linux";
  nixos.configurations.security-lab-aarch64 = mkHost "aarch64-linux";
}
