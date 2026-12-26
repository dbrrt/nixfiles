{ config, ... }:
{
  nixos.modules.sandbox = {
    imports = [
      config.nixos.modules.overlays
      config.nixos.modules.sandbox-system
    ];
  };
}
