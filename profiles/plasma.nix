{ config, ... }:
{
  nixos.modules.plasma = {
    imports = [
      config.nixos.modules.overlays
      config.nixos.modules.plasma-system
    ];
  };
}
