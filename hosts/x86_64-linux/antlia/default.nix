{ ... }:

{
  imports = [

    ./adb.nix
    # ./aerothemeplasma.nix
    ./audio.nix
    ./bluetooth.nix
    ./bootloader.nix
    ./gdm.nix
    ./networking.nix
    ./nvidia.nix
    ./pcscd.nix
    ./hardware.nix
    ./printing.nix
    ./programs.nix
    ./tailscale.nix
    ./yubikey-touch-detector.nix

  ];

  users.users.lsqc.initialHashedPassword = "$y$j9T$xB197CaW0t2ECiddOMgVc1$KLU3d8tdDz9Q4LYFI/oFnRmgFw14PO0I2Wsdl2J8dgB";
}
