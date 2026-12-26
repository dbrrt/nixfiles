{ lib, ... }:

{
  imports = [
    ./vm-guest.nix
    ../../modules/common/nix.nix
    ../../modules/common/base.nix
    ../../modules/profiles/server.nix
  ];

  networking.hostName = "server";

  # The example guest has no SSH key. A real server keeps password login off.
  services.openssh.settings.PasswordAuthentication = lib.mkForce true;
}
