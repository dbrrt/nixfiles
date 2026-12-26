{ ... }:

{
  imports = [
    ./vm-guest.nix
    ../../modules/profiles/daily.nix
    ../../modules/desktop/gnome.nix
    ../../modules/profiles/development.nix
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
