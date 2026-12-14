{
  config,
  ...
}:

{
  programs.fuzzel = {

    enable = true;

    settings = {
      colors = {
        text = "ffffffff";
        background = "000000bb";
        input = "e8fc03ff";
        selection-text = "37faa2ff";
        selection = "1f1f1fff";
        selection-match = "00ff08ff";
        border = "61ffc4ff";
      };
      border = {
        radius = 0;
      };
      main = {
        auto-select = true;
        enable-mouse = false;
        layer = "overlay";
        use-bold = true;
        placeholder = "...";
        font = "${config.theme.font.family}:size=${toString config.theme.font.size}";
      };
    };
  };
}
