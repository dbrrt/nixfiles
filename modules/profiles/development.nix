{ pkgs, ... }:

{
  programs.direnv.enable = true;

  virtualisation.podman.enable = true;

  environment.systemPackages = with pkgs; [
    git
    gcc
    gnumake
    cmake
    pkg-config
  ];
}
