{ ... }:

{
  imports = [
    ./vm-guest.nix
    ../../modules/common/nix.nix
    ../../modules/common/base.nix
    ../../modules/profiles/sandbox.nix
  ];

  networking.hostName = "sandbox";
}
