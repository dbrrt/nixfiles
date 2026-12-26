{ config, ... }:
{
  nixos.modules.hyprland = {
    imports = [
      config.nixos.modules.overlays
      config.nixos.modules.hyprland-system
    ];
  };
}
