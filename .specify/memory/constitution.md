# Nix Recipes Constitution

Nix Recipes is a public flake of reusable NixOS modules. Hosts import the
recipes they need. Specs, plans, and the wave order stay local.

## Core Principles

### I. Modules, Not Hosts
A recipe is an importable NixOS module. Disks, bootloader, hostname, users,
and SSH keys belong in host files. A module MUST NOT assume a disk layout or
a real username.

*Testable in review*: does this change put a disk device, hostname, or real
user into a recipe module? If yes, block it.

### II. Hardware Stays Out of Recipes
Recipe modules are hardware-agnostic. Example hosts are QEMU/KVM guests with
placeholder disks. GPU, firmware quirks, and machine-specific boot settings
stay in host files.

*Testable in review*: does a recipe module name a GPU driver, a machine
firmware blob path, or a physical disk? If yes, block it.

### III. Both Linux Architectures
Flake outputs MUST cover `aarch64-linux` and `x86_64-linux`. A new module or
example host that evaluates on only one of those systems is incomplete.

*Testable in review*: does a flake output omit either Linux system? If yes,
block it.

### IV. No Secrets in the Repository
Passwords, private keys, tokens, and age/sops ciphertext for real hosts MUST
NOT be committed. Example hosts MAY use a documented placeholder password for
a VM guest.

*Testable in review*: does the diff add a secret, a private key, or a real
credential? If yes, block it.

### V. Public Repository, Local Specs
`specs/` stays local and is never committed, force-added, or linked from a
committed file. The wave order lives in the local roadmap.

*Testable in review*: does a commit add `specs/` or a committed link to it?
If yes, block it.

### VI. Named Exit Check
Every wave names its exit check before implementation. When `nix` is missing
on the authoring machine, the exit is a review of the Nix expressions. Once
CI exists, flake evaluation on Linux is the gate.

*Testable in review*: did the wave land without the exit check it named? If
yes, the wave stays open.

## Constraints

- **Target.** NixOS machines and VMs. nix-darwin and Home Manager are out of
  scope unless a later constitution amendment adds them.
- **nixpkgs.** Pin `github:NixOS/nixpkgs/nixos-unstable`.
- **Desktops.** Daily is a workstation base. GNOME, Plasma, and Hyprland are
  optional modules.
- **Security recipe.** Investigation tools only: capture, scan, and inspect.
  Do not add exploit frameworks.
- **Docs.** `README.md` follows the Express shape. The recipe catalog lives
  in OpenMint under `docs/`.

## Workflow

- Work is grouped into numbered waves, one local `specs/NNN-name/` directory
  each, with one exit check.
- The order is `/speckit-specify`, `/speckit-clarify` when something is
  ambiguous, `/speckit-plan`, `/speckit-tasks`, `/speckit-analyze`,
  `/speckit-implement`.
- A plan has a Constitution Check that names the principles it touches.
- A wave that misses its exit stays open. The exit is not rewritten to match
  the result.
- After each wave lands, commit that wave's tracked files and push to
  `origin main`. Do not force-push.

## Governance

This constitution takes precedence over habit. An amendment is a commit that
edits this file, raises the version, and updates the specs it affects.
Principle V cannot be waived for a single wave.

**Version**: 1.0.0 | **Ratified**: 2026-12-26 | **Last Amended**: 2026-12-26
