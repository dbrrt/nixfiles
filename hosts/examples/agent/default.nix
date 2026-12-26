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
      "development"
      "agentic"
    ];
    extraModules = [ hostModules ];
  };
in
{
  nixos.configurations.agent = mkHost "x86_64-linux";
  nixos.configurations.agent-aarch64 = mkHost "aarch64-linux";
}
