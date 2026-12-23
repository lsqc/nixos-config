{ lib, ... }:

{
  boot.loader = {
    systemd-boot.enable = lib.mkForce false;

    grub = {
      enable = true;
      efiSupport = false;
      splashImage = ../../../assets/bootsplash.png;
    };
  };
}
