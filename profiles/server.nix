{ config, ... }:
{
  nixos.modules.server = {
    imports = [
      config.nixos.modules.overlays
      config.nixos.modules.server-system
    ];
  };
}
