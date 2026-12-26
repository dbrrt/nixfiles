{ config, ... }:
{
  nixos.modules.development = {
    imports = [
      config.nixos.modules.overlays
      config.nixos.modules.development-system
    ];
  };
}
