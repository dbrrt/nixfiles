# Nix Recipes

Reusable NixOS modules for daily use, development, sandboxing, kernel work,
agentic tooling, servers, and security investigation. Principles are in
`.specify/memory/constitution.md`.

## Stack

- NixOS modules exported from `flake.nix`
- nixpkgs `nixos-unstable`
- Systems: `aarch64-linux` and `x86_64-linux`
- Docs: OpenMint under `docs/`

## Layout

- `modules/common/` — Nix settings and base system
- `modules/profiles/` — daily, development, sandbox, kernel, agentic, server, security
- `modules/desktop/` — optional GNOME, Plasma, Hyprland
- `hosts/examples/` — QEMU guest examples
- `docs/` — OpenMint catalog

Hosts own disks, bootloader, hostname, users, and keys.

## Commands

```
nix flake check
nix fmt
nixos-rebuild build --flake .#workstation
openmint validate docs
openmint build docs --out dist
```

This authoring Mac may not have `nix`. Evaluation then happens in CI or on a
NixOS host.

## Planning

Work follows Spec Kit in numbered waves: one local feature directory per
wave, one exit check per wave.

`specs/` is ignored by git, and this repository is public. Never commit it,
force-add it, or link to it from a committed file.

## Documentation

- NixOS manual: https://nixos.org/manual/nixos/stable/
- Nix flake manual: https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-flake.html
- OpenMint: https://github.com/dbrrt/openmint
