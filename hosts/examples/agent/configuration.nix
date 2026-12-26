{ ... }:

{
  imports = [
    ../../../lib/vm-guest.nix
  ];

  networking.hostName = "agent";

  nixRecipes.development.languages = {
    python = true;
    node = true;
  };
}
