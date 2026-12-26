{ findModulesList, ... }:
{
  nixos.modules.security-system = {
    imports = findModulesList ./.;
  };
}
