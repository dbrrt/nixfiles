{ ... }:

{
  imports = [
    ./vm-guest.nix
    ../../modules/profiles/daily.nix
    ../../modules/profiles/development.nix
    ../../modules/profiles/kernel.nix
  ];

  networking.hostName = "kernel-lab";
}
