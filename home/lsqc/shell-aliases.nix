lib: pkgs: editor-cmd: {
  ls = "ls -lsa";
  l = "ls -lsa";
  ll = "ls -l";
  la = "ls -a";

  zz = "EDITOR=${editor-cmd} yazi";
  ed = editor-cmd;
  vi = editor-cmd;
  vim = editor-cmd;
  nvim = editor-cmd;
  x = editor-cmd;

  jj = "${lib.getExe pkgs.just}";

  g = "git";
  cg = "cargo";
  cr = "cargo run";

  cat = "bat";
  pat = "bat -p";

  # home = "home-manager";

  cd = "z";

  traceroute = "${lib.getExe pkgs.mtr}";
  neofetch = "${lib.getExe pkgs.fastfetch}";
  clipboard = "wl-copy";
  clip = "wl-copy";
  nd = "nix develop";
  psh = "nix-shell -p";
  sudo = "doas";

  clock = "${lib.getExe pkgs.clock-rs}";
  df = "${lib.getExe pkgs.duf}";
}
