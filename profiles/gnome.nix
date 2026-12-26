{ config, ... }:
{
  nixos.modules.gnome = {
    imports = [
      config.nixos.modules.overlays
      config.nixos.modules.gnome-system
    ];
  };
}
