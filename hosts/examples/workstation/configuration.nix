{ ... }:

{
  imports = [
    ../../../lib/vm-guest.nix
  ];

  networking.hostName = "workstation";

  nixRecipes.development.languages = {
    zig = true;
    rust = true;
    go = true;
    python = true;
    node = true;
    bun = true;
  };
}
