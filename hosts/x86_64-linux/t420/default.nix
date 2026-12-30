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
    ./40c3-wifi.nix
  ];

  services.resolved.enable = lib.mkForce false;

  programs.nix-ld.enable = true;

  networking = {
    hostName = "t420";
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
