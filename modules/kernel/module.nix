{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    bc
    bison
    flex
    openssl
    elfutils
    pahole
    qemu
    gdb
    bpftrace
    ncurses
    pkg-config
  ];
}
