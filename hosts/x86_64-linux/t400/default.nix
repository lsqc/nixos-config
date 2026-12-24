{
  inputs,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./adb.nix
    ./audio.nix
    ./bluetooth.nix
    ./bootloader.nix
    ./hardware.nix
    ./logind.nix
    ./net.nix
    ./printing.nix
    ./resolved.nix
    ./tailscale.nix
    ./tor.nix
    ./yubikey-touch-detector.nix
  ];

  services.resolved.enable = lib.mkForce false;

  programs.nix-ld.enable = true;

  users.users.lsqc.initialHashedPassword = "$y$j9T$BY38.ZmcmHCIzKGSZX1IU.$ssB66xYAHHVmjUdgU1FcUdbieooIs398aCuc/UZL0L/";
  networking = {
    hostName = "t400";
    networkmanager.enable = true;
    #    resolvconf.enable = true;
  };

  environment.systemPackages = [
    inputs.wlmaker.packages.${pkgs.system}.default
    (pkgs.callPackage ../../../assets/xcursor-plan9/default.nix { })

    pkgs.clang
    pkgs.prismlauncher
    pkgs.dia
  ];

}
