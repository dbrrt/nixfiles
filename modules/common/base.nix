{ lib, pkgs, ... }:

{
  time.timeZone = lib.mkDefault "UTC";
  i18n.defaultLocale = lib.mkDefault "en_US.UTF-8";

  networking.networkmanager.enable = lib.mkDefault true;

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
