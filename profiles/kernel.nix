{ config, ... }:
{
  nixos.modules.kernel = {
    imports = [
      config.nixos.modules.overlays
      config.nixos.modules.kernel-system
    ];
  };
}
