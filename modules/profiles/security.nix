{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    tcpdump
    wireshark-cli
    nmap
    binwalk
    sleuthkit
    yara
  ];
}
