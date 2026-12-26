{ ... }:
{
  nixos.modules.nix-system = {
    imports = [ ./nix.nix ];
  };

  nixos.modules.base-system = {
    imports = [
      ./locale.nix
      ./networking.nix
      ./packages.nix
    ];
  };
}
