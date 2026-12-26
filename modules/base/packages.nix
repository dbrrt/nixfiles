{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    curl
    wget
    vim
    htop
    tmux
    file
    unzip
  ];
}
