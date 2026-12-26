{ pkgs, ... }:

{
  boot.enableContainers = true;

  virtualisation.podman = {
    enable = true;
    dockerCompat = false;
  };

  environment.systemPackages = with pkgs; [
    bubblewrap
    systemd
  ];
}
