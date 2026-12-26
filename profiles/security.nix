{ config, ... }:
{
  nixos.modules.security = {
    imports = [
      config.nixos.modules.overlays
      config.nixos.modules.security-system
    ];
  };
}
