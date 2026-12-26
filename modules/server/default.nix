{ findModulesList, ... }:
{
  nixos.modules.server-system = {
    imports = findModulesList ./.;
  };
}
