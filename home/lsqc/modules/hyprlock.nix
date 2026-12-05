{ config, ... }:

{
  programs.hyprlock = {
    enable = true;

    settings = {
      general = {
        fail_timeout = 2000;
        hide_cursor = true;
        ignore_empty_input = true;
      };

      background = [
        {
          path = "screenshot";
          brightness = 0.4;
          blur_passes = 3;
          blur_size = 20;
        }
      ];

      label = [
        # clock
        {
          font_size = 40;
          color = "rgb(9918f5)";
          font_family = "${config.theme.font.family}";
          position = "0, 300";
          monitor = "";
          font_weight = "bold";
          text = "<span>$TIME</span>";
          font_color = "rgba(216, 222, 233, 0.75)";
          shadow_passes = 2;
        }
        # date
        {
          font_size = 18;
          color = "rgb(ed66b3)";
          font_family = "${config.theme.font.family}";
          position = "0, 245";
          monitor = "";
          text = "cmd[update: 1000] echo \"<span><i>$(date +%F)</i></span>\"";
          shadow_passes = 2;
        }
        # hostname
        {
          size = "200, 50";
          position = "0, 210";
          monitor = "";
          color = "rgb(1fff80)";
          text = "<span><i>${config.host}</i></span>";
          font_family = "${config.theme.font.family}";
          font_color = "rgb(52, 235, 210)";
          inner_color = "rgb(91, 96, 120)";
          outer_color = "rgb(24, 25, 38)";
          shadow_passes = 2;
        }
        # user name
        {
          size = "200, 50";
          position = "0, 20";
          monitor = "";
          text = "<span>$USER</span>";
          font_family = "${config.theme.font.family}";
          font_color = "rgb(202, 211, 245)";
          inner_color = "rgb(91, 96, 120)";
          outer_color = "rgb(24, 25, 38)";
          shadow_passes = 2;
        }
        # battery
        {
          font_size = 15;
          color = "rgb(eef20a)";
          font_family = "${config.theme.font.family}";
          position = "0, -300";
          monitor = "";
          max-width = 500;
          text = (
            if config.host == "antlia" then
              ""
            else
              "cmd[update:1000] echo \"<span>$(cat /sys/class/power_supply/BAT0/capacity)%</span>\""
          );
          shadow_passes = 2;
        }
      ];

      image = [
        {
          monitor = "";
          size = 100;
          path = "${../../../assets/pfp.png}";
          position = "0, 100";
        }
      ];

      input-field = [
        {
          size = "200, 50";
          position = "0, -70";
          monitor = "";
          dots_size = 0.2;
          dots_center = true;
          fade_on_empty = false;
          outline_thickness = 3;
          placeholder_text = "<span>Password...</span>";
          shadow_passes = 2;
        }
      ];
    };
  };
}
