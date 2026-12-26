<h1 align="center">nix-recipes</h1>

<p align="center">
<b>Reusable NixOS modules for daily machines, development, sandboxes, kernel work, agents, servers, and investigation.</b>
</p>

<p align="center">
  <a href="https://github.com/dbrrt/nix-recipes/actions/workflows/ci.yml"><img alt="Tests" src="https://img.shields.io/github/actions/workflow/status/dbrrt/nix-recipes/ci.yml?branch=main&label=tests" /></a>
</p>

<p align="center">
  <a href="docs/index.mdx">Docs</a> ·
  <a href="#install">Install</a> ·
  <a href="#features">Features</a> ·
  <a href="#quick-start">Quick start</a> ·
  <a href="#build-from-source">Build from source</a>
</p>

```nix
{
  imports = [
    inputs.nix-recipes.nixosModules.daily
    inputs.nix-recipes.nixosModules.gnome
    inputs.nix-recipes.nixosModules.development
  ];
}
```

## Install

Nix Recipes requires Nix with flakes enabled.

```nix
{
  inputs.nix-recipes.url = "github:dbrrt/nix-recipes";
}
```

## Features

- Importable NixOS modules for daily, development, sandbox, kernel, agentic, server, and investigation hosts.
- Optional GNOME, Plasma, and Hyprland modules.
- Example QEMU guests for `x86_64-linux` and `aarch64-linux`.

## Docs

[Recipe catalog](docs/index.mdx)

## Quick start

Build an example guest from a checkout.

```bash
nixos-rebuild build --flake .#workstation
```

## Build from source

Clone the repository, then evaluate the flake on a Linux builder.

| Task | Description |
| --- | --- |
| `nix flake check` | Evaluate the flake outputs |
| `nix fmt` | Format Nix files |
| `nixos-rebuild build --flake .#workstation` | Build the workstation example |
| `openmint validate docs` | Check the OpenMint catalog |
| `openmint build docs --out dist` | Write the docs site |
