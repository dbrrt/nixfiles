{ lib, ... }:

{
  imports = [
    ../../../lib/vm-guest.nix
  ];

  networking.hostName = "server";

  # The example guest has no SSH key. A real server keeps password login off.
  services.openssh.settings.PasswordAuthentication = lib.mkForce true;
}
