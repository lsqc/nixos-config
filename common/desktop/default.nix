{
  inputs,
  pkgs,
  ...
}:

{
  imports = [
    ../pcscd.nix
    ../console.nix

    ./btrfs.nix
    ./doas.nix
    ./emoji.nix
    ./emulation.nix
    ./fonts.nix
    ./dn42.nix
  ];

  nixpkgs.overlays = [
    inputs.niri.overlays.niri
    inputs.helium.overlays.default
  ];

  boot = {
    plymouth = {
      enable = true;
      theme = "blahaj";
      themePackages = with pkgs; [ plymouth-blahaj-theme ];
    };
  };

  hardware.graphics.enable = true;
  security.polkit.enable = true;

  programs = {
    nix-ld.enable = true;
    seahorse.enable = true;
    wireshark.enable = true;

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };
  };

  environment = {

    pathsToLink = [
      "/share/applications"
      "/share/xdg-desktop-portal"
    ];

    variables = {
      BROWSER = "firefox";
      EDITOR = "hx";
    };

    systemPackages = with pkgs; [

      gimp
      inkscape
      keepassxc

      openscad

      telegram-desktop
      signal-desktop
      thunderbird
      # pidgin -> removed because of gtk2  dependency

      prusa-slicer
      tor-browser

      pavucontrol
      pkg-config
    ];
  };

  # keyring
  services = {
    gnome.gnome-keyring = {
      enable = true;
    };
  };

  security.pam.services.login.enableGnomeKeyring = true;
}
