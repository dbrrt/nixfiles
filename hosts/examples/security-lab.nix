{ ... }:

{
  imports = [
    ./vm-guest.nix
    ../../modules/common/nix.nix
    ../../modules/common/base.nix
    ../../modules/profiles/security.nix
    ../../modules/profiles/sandbox.nix
  ];

  networking.hostName = "security-lab";
}
