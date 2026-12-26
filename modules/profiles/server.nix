{ lib, ... }:

{
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  services.journald.extraConfig = ''
    SystemMaxUse=500M
  '';

  system.autoUpgrade = {
    enable = lib.mkDefault true;
    allowReboot = lib.mkDefault false;
  };
}
