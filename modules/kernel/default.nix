{ findModulesList, ... }:
{
  nixos.modules.kernel-system = {
    imports = findModulesList ./.;
  };
}
