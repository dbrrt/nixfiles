{ config, ... }:
{
  nixos.modules.nix = {
    imports = [
      config.nixos.modules.overlays
      config.nixos.modules.nix-system
    ];
  };
}
