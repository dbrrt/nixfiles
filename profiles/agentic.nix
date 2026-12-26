{ config, ... }:
{
  nixos.modules.agentic = {
    imports = [
      config.nixos.modules.overlays
      config.nixos.modules.agentic-system
    ];
  };
}
