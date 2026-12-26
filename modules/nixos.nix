{
  inputs,
  lib,
  config,
  ...
}:
let
  inherit (lib) mkOption types;
  publicModules = [
    "nix"
    "base"
    "daily"
    "gnome"
    "plasma"
    "hyprland"
    "development"
    "sandbox"
    "kernel"
    "agentic"
    "server"
    "security"
  ];
in
{
  options.nixos.modules = mkOption {
    type = types.lazyAttrsOf types.deferredModule;
    default = { };
  };

  options.nixos.configurations = mkOption {
    type = types.lazyAttrsOf (
      types.submodule {
        options = {
          system = mkOption {
            type = types.str;
            default = "x86_64-linux";
          };
          profiles = mkOption {
            type = types.listOf types.str;
            default = [ ];
          };
          extraModules = mkOption {
            type = types.listOf types.deferredModule;
            default = [ ];
          };
        };
      }
    );
    default = { };
  };

  config.flake.nixosConfigurations = lib.mapAttrs (
    _: cfg:
    inputs.nixpkgs.lib.nixosSystem {
      inherit (cfg) system;
      specialArgs = {
        inherit inputs;
      };
      modules = map (name: config.nixos.modules.${name}) cfg.profiles ++ cfg.extraModules;
    }
  ) config.nixos.configurations;

  config.flake.nixosModules = lib.genAttrs publicModules (name: config.nixos.modules.${name});
}
