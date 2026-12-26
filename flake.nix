{
  description = "Curated NixOS recipes";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "aarch64-linux"
        "x86_64-linux"
      ];
      mkHost =
        system: hostModule:
        nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [ hostModule ];
        };
    in
    {
      inherit systems;
      nixosModules = {
        nix = ./modules/common/nix.nix;
        base = ./modules/common/base.nix;
        daily = ./modules/profiles/daily.nix;
        gnome = ./modules/desktop/gnome.nix;
        plasma = ./modules/desktop/plasma.nix;
        hyprland = ./modules/desktop/hyprland.nix;
        development = ./modules/profiles/development.nix;
        sandbox = ./modules/profiles/sandbox.nix;
        kernel = ./modules/profiles/kernel.nix;
        agentic = ./modules/profiles/agentic.nix;
        server = ./modules/profiles/server.nix;
        security = ./modules/profiles/security.nix;
      };
      nixosConfigurations = {
        workstation = mkHost "x86_64-linux" ./hosts/examples/workstation.nix;
        workstation-aarch64 = mkHost "aarch64-linux" ./hosts/examples/workstation.nix;
        kernel-lab = mkHost "x86_64-linux" ./hosts/examples/kernel-lab.nix;
        kernel-lab-aarch64 = mkHost "aarch64-linux" ./hosts/examples/kernel-lab.nix;
        sandbox = mkHost "x86_64-linux" ./hosts/examples/sandbox.nix;
        sandbox-aarch64 = mkHost "aarch64-linux" ./hosts/examples/sandbox.nix;
        agent = mkHost "x86_64-linux" ./hosts/examples/agent.nix;
        agent-aarch64 = mkHost "aarch64-linux" ./hosts/examples/agent.nix;
        server = mkHost "x86_64-linux" ./hosts/examples/server.nix;
        server-aarch64 = mkHost "aarch64-linux" ./hosts/examples/server.nix;
        security-lab = mkHost "x86_64-linux" ./hosts/examples/security-lab.nix;
        security-lab-aarch64 = mkHost "aarch64-linux" ./hosts/examples/security-lab.nix;
      };
    };
}
