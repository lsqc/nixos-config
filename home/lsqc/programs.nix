{
  pkgs,
  inputs,
  ...
}:

let
  cli-pkgs = with pkgs; [
    inputs.agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.kirikae.packages.${pkgs.stdenv.hostPlatform.system}.default

    htop
    playerctl
    ipcalc
    calc
    cargo
    clock-rs
    onefetch
    gnumake
    speedtest-cli
    timer
    asciiquarium-transparent
    feh
    comma
    ffmpeg
    wireguard-tools
    clang
    whois
    killall
    # yt-dlp --> broken: (rusty-v8-150.4.0 build failure)
    usbutils
    fzf
    just
    mtr
    brightnessctl
    yazi
    pandoc
    opentofu
    tldr
    wl-mirror
    wl-clipboard
    wlr-randr

    scrcpy
    openvpn
    tokei
    jellycli
    zig
    fpc
    pv
    minicom
    unzip
    zip
  ];

  graphical-stuff = with pkgs; [
    (pkgs.callPackage ../../assets/xcursor-plan9 { })

    vlc
    swaybg
    libreoffice-qt
    # arandr
    yubioath-flutter
    steam
    jameica
    ghidra
    kicad
    mumble
    wireshark
  ];
in
{
  home.packages =
    with pkgs;
    cli-pkgs
    ++ graphical-stuff
    ++ [

      pngquant
      scrot

      pamixer

      libnotify

      texliveSmall

      xwayland-satellite
    ];
}
