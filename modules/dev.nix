{ inputs, self, ... }:
{
  perSystem =
    { system, ... }:
    let
      hostSuffix = if system == "aarch64-linux" then "-aarch64" else "";
      hostToplevel = name: self.nixosConfigurations.${name + hostSuffix}.config.system.build.toplevel;
    in
    {
      formatter = inputs.nixpkgs.legacyPackages.${system}.nixfmt;
      checks = {
        workstation = hostToplevel "workstation";
        kernel-lab = hostToplevel "kernel-lab";
        sandbox = hostToplevel "sandbox";
        agent = hostToplevel "agent";
        server = hostToplevel "server";
        security-lab = hostToplevel "security-lab";
      };
    };
}
