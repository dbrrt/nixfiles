{ config, ... }:
{
  nixos.modules.base = {
    imports = [
      config.nixos.modules.overlays
      config.nixos.modules.base-system
    ];
  };
}
