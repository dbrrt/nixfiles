{ findModulesList, ... }:
{
  nixos.modules.daily-system = {
    imports = findModulesList ./.;
  };
}
