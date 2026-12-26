{ config, ... }:
{
  nixos.modules.daily = {
    imports = [
      config.nixos.modules.overlays
      config.nixos.modules.nix
      config.nixos.modules.base
      config.nixos.modules.daily-system
    ];
  };
}
