{ ... }:
{
  nixos.modules.plasma-system =
    { ... }:
    {
      services.displayManager.sddm.enable = true;
      services.desktopManager.plasma6.enable = true;
    };
}
