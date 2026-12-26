{ ... }:

{
  imports = [
    ../../../lib/vm-guest.nix
  ];

  networking.hostName = "sandbox";
}
