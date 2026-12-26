{ findModulesList, ... }:
{
  nixos.modules.agentic-system = {
    imports = findModulesList ./.;
  };
}
