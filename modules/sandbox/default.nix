{ findModulesList, ... }:
{
  nixos.modules.sandbox-system = {
    imports = findModulesList ./.;
  };
}
