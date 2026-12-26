{ pkgs, ... }:

{
  virtualisation.podman.enable = true;

  environment.systemPackages = with pkgs; [
    git
    gh
    tmux
    ripgrep
    fd
    jq
    python3
    nodejs
  ];
}
