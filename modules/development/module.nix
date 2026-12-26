{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.nixRecipes.development.languages;
in
{
  options.nixRecipes.development.languages = {
    zig = lib.mkEnableOption "the Zig toolchain";
    rust = lib.mkEnableOption "the Rust toolchain";
    go = lib.mkEnableOption "the Go toolchain";
    python = lib.mkEnableOption "Python 3";
    node = lib.mkEnableOption "Node.js";
    bun = lib.mkEnableOption "Bun";
  };

  config = {
    programs.direnv.enable = true;

    virtualisation.podman.enable = true;

    environment.systemPackages =
      (with pkgs; [
        git
        gcc
        gnumake
        cmake
        pkg-config
      ])
      ++ lib.optional cfg.zig pkgs.zig
      ++ lib.optional cfg.rust pkgs.rustc
      ++ lib.optional cfg.rust pkgs.cargo
      ++ lib.optional cfg.go pkgs.go
      ++ lib.optional cfg.python pkgs.python3
      ++ lib.optional cfg.node pkgs.nodejs
      ++ lib.optional cfg.bun pkgs.bun;
  };
}
