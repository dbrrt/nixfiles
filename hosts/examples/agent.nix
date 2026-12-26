{ ... }:

{
  imports = [
    ./vm-guest.nix
    ../../modules/common/nix.nix
    ../../modules/common/base.nix
    ../../modules/profiles/development.nix
    ../../modules/profiles/agentic.nix
  ];

  networking.hostName = "agent";

  nixRecipes.development.languages = {
    python = true;
    node = true;
  };
}
