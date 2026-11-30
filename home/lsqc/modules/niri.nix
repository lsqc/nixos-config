{
  inputs,
  config,
  lib,
  pkgs,
  theme-settings,
  ...
}:

let
  terminal = if (config.host == "t420" || config.host == "t430") then "alacritty" else "ghostty";
  screens = {
    main = {
      center = "Samsung Electric Company LC34G55T HNTX202231";
      right = "Dell Inc. DELL P2415Q D8VXF03509FB";
      left = "Dell Inc. DELL P2415Q D8VXF99J0DVB";
    };
    twinkpad = {
      internal = "LVDS-1";
      external = "VGA-1";
    };
  };
in
{
  nixpkgs.overlays = [ inputs.niri.overlays.niri ];

  programs.niri = {
    enable = true;
    package = pkgs.niri;
    settings = {

      prefer-no-csd = true;

      xwayland-satellite.enable = true;

      input = {
        focus-follows-mouse.enable = true;
        touchpad.enable = false;

        mouse = {
          accel-profile = "flat";
          accel-speed = if (config.host == "t420" || config.host == "t430") then 1 else 0.9;
        };

        keyboard = import ../../../common/xkb.nix;
      };

      outputs = {
        "${screens.main.center}" = {
          mode = {
            height = 1440;
            width = 3440;
            refresh = 164.998993;
          };
          scale = 1;
          focus-at-startup = config.host == "antlia";
          position = {
            x = 0;
            y = 0;
          };
        };

        # left
        "${screens.main.left}" = {
          mode = {
            height = 1440;
            width = 2560;
            refresh = 59.951;
          };
          scale = 1;
          position = {
            x = -2560;
            y = 0;
          };
        };
        # right
        "${screens.main.right}" = {
          mode = {
            height = 1440;
            width = 2560;
            refresh = 59.951;
          };
          scale = 1;
          position = {
            x = 3440;
            y = 0;
          };
        };

        "${screens.twinkpad.internal}" = {
          scale = 1;
          # focus-at-startup = true;
          position = {
            x = 0;
            y = 0;
          };
        };

        "${screens.twinkpad.external}" = {
          scale = 1;
          focus-at-startup = (config.host == "t420" || config.host == "t430");
          position = {
            x = 1600;
            y = 0;
          };
        };
      };
      workspaces =
        let
          main-screen =
            if config.host == "antlia" then "${screens.main.center}" else "${screens.twinkpad.external}";
        in
        {
          "1" = {
            open-on-output = "${main-screen}";
          };
          "2" = {
            open-on-output = "${main-screen}";
          };
          "F" = {
            open-on-output = "${
              if config.host == "antlia" then screens.main.right else screens.twinkpad.internal
            }";
          };
          "6" = {
            open-on-output = "${main-screen}";
          };
          "8" = {
            open-on-output = "${screens.main.center}";
          };
          "9" = {
            open-on-output = "${
              if config.host == "antlia" then screens.main.right else screens.twinkpad.internal
            }";
          };
          "0" = {
            open-on-output = "${
              if config.host == "antlia" then screens.main.right else screens.twinkpad.internal
            }";
          };
          "!" = {
            open-on-output = "${if config.host == "antlia" then main-screen else screens.twinkpad.internal}";
          };
        };

      animations = {
        slowdown = 0.5;
      };

      cursor = {
        theme = "plan9";
        # theme = ""default";
        size = 7;
      };

      environment = {
        DISPLAY = ":0";
        GDK_BACKEND = "wayland,x11";
        MOZ_ENABLE_WAYLAND = "1";
      };

      spawn-at-startup = [
        { command = [ (if config.host == "antlia" then "waybar" else "") ]; }
        { command = [ "polkit-kde-agent" ]; }
        {
          command = [
            "${lib.getExe pkgs.yubikey-touch-detector} -libnotify"
          ];
        }
        { command = [ "${lib.getExe pkgs.fuzzel}" ]; }
        {
          command = [
            "${lib.getExe pkgs.swaybg}"
            "-i"
            "${config.home.homeDirectory}/.local/share/wallpapers/latest.png"
            "-m"
            "fill"
          ];
        }
        { command = [ "niri msg action focus-workspace 1" ]; }
      ];

      binds =
        let
          actions = config.lib.niri.actions;
          terminalCommand = [
            "${terminal}"
            "-e"
            "tmux"
          ];
          lockCommand = "hyprlock";
        in
        {
          "Mod+Return".action = actions.spawn terminalCommand;
          "Mod+Shift+Return".action = actions.spawn terminal;
          "Mod+Backspace".action = actions.spawn "fuzzel";

          "Mod+Shift+E" = {
            allow-when-locked = false;
            action.quit.skip-confirmation = false;
          };

          "Mod+Alt+L".action = actions.spawn [ lockCommand ];

          "Mod+1".action = actions.focus-workspace "1";
          "Mod+2".action = actions.focus-workspace "2";
          "Mod+9".action = actions.focus-workspace "9";
          "Mod+6".action = actions.focus-workspace "6";
          "Mod+8".action = actions.focus-workspace "8";
          "Mod+F9".action = actions.focus-workspace "F";
          "Mod+0".action = actions.focus-workspace "0";
          "Mod+F1".action = actions.focus-workspace "!";

          "Mod+H".action = actions.focus-column-or-monitor-left;
          "Mod+L".action = actions.focus-column-or-monitor-right;
          "Mod+J".action = actions.focus-window-or-workspace-down;
          "Mod+K".action = actions.focus-window-or-workspace-up;

          # move workspaces
          "Mod+Ctrl+Shift+H".action = actions.move-workspace-to-monitor-left;
          "Mod+Ctrl+Shift+J".action = actions.move-workspace-to-monitor-down;
          "Mod+Ctrl+Shift+K".action = actions.move-workspace-to-monitor-up;
          "Mod+Ctrl+Shift+L".action = actions.move-workspace-to-monitor-right;

          "Mod+C".action = actions.center-visible-columns;

          "Mod+Home".action = actions.focus-column-first;
          "Mod+End".action = actions.focus-column-last;

          "Mod+Shift+H".action = actions.move-column-left;
          "Mod+Shift+L".action = actions.move-column-right;
          "Mod+Shift+K".action = actions.move-column-to-workspace-up;
          "Mod+Shift+J".action = actions.move-column-to-workspace-down;
          "Mod+Shift+Space".action = actions.toggle-window-floating;

          "Mod+F".action = actions.maximize-column;
          "Mod+Shift+F".action = actions.fullscreen-window;
          "Mod+O".action = actions.toggle-overview;
          "Mod+Space".action = actions.toggle-overview;
          "Mod+Shift+Q".action = actions.close-window;

          "Print".action.screenshot = [ ];

          "Alt+Tab".action = actions.focus-workspace-previous;

          # XF86

          # player
          "Shift+XF86AudioLowerVolume" = {
            action.spawn = [
              "playerctl"
              "play-pause"
            ];
            allow-when-locked = true;
          };
          "Shift+XF86AudioRaiseVolume" = {
            action.spawn = [
              "playerctl"
              "previous"
            ];
            allow-when-locked = true;
          };
          "Shift+XF86AudioMute" = {
            action.spawn = [
              "playerctl"
              "next"
            ];
            allow-when-locked = true;
          };

          # volume control
          XF86AudioRaiseVolume = {
            action.spawn = [
              "wpctl"
              "set-volume"
              "@DEFAULT_AUDIO_SINK@"
              "0.1+"
            ];
            allow-when-locked = true;
          };
          XF86AudioLowerVolume = {
            action.spawn = [
              "wpctl"
              "set-volume"
              "@DEFAULT_AUDIO_SINK@"
              "0.1-"
            ];
            allow-when-locked = true;
          };
          XF86AudioMute = {
            action.spawn = [
              "wpctl"
              "set-mute"
              "@DEFAULT_AUDIO_SINK@"
              "toggle"
            ];
            allow-when-locked = true;
          };
          XF86AudioMicMute = {
            action.spawn = [
              "wpctl"
              "set-mute"
              "@DEFAULT_AUDIO_SOURCE@"
              "toggle"
            ];
            allow-when-locked = true;
          };

          XF86AudioPlay = {
            action.spawn = [
              "playerctl"
              "play-pause"
            ];
          };
          XF86AudioPause = {
            action.spawn = [
              "playerctl"
              "play-pause"
            ];
          };
          XF86AudioNext = {
            action.spawn = [
              "playerctl"
              "next"
            ];
          };
          XF86AudioPrev = {
            action.spawn = [
              "playerctl"
              "previous"
            ];
          };

          XF86MonBrightnessUp = {
            action.spawn = [
              "brightnessctl"
              "set"
              "+10%"
            ];
          };
          XF86MonBrightnessDown = {
            action.spawn = [
              "brightnessctl"
              "set"
              "10%-"
            ];
          };
        };

      layout = {

        gaps = 10;
        default-column-width = {
          proportion = 0.95;
        };

        border = {
          enable = true;
          width = 1.3;
          active.gradient = {
            relative-to = "workspace-view";
            angle = 30;
            from = "oklch(0.72 0.18 160)";
            to = "oklch(0.78 0.14 195)";
            in' = "oklab";
          };

          inactive.gradient = {
            relative-to = "workspace-view";
            angle = 30;
            from = "oklch(0.45 0.01 240)";
            to = "oklch(0.55 0.015 220)";
            in' = "oklab";
          };
        };

        focus-ring.enable = false;

        background-color = "transparent";
      };

      layer-rules = [
        {
          matches = [ { namespace = "^wallpaper$"; } ];
          place-within-backdrop = true;
        }
      ];

      hotkey-overlay = {
        skip-at-startup = true;
      };

      window-rules =
        let
          full-width = [
            "Alacritty"
            "firefox"
            "signal"
          ];
        in
        [
          {
            matches = [
              {
                app-id = "^firefox$";
                title = "^Picture-in-Picture$";
              }
            ];
          }
          {
            matches = [
              {
                app-id = "Alacritty";
              }
            ];
            opacity =
              theme-settings.terminal.transparency.${config.host}
                or theme-settings.terminal.transparency.fallback;
          }
          {
            matches = [
              {
                app-id = "com.mitchellh.ghostty";
              }
            ];
            draw-border-with-background = false;
            default-column-width = {
              proportion = 1.0;
            };
          }
          {
            matches = [
              {
                app-id = "fuzzel";
              }
            ];
            opacity = 0.75;
          }
        ]
        ++ map (id: {
          matches = [ { app-id = "${id}"; } ];
          default-column-width = {
            proportion = 1.0;
          };
        }) full-width;
    };
  };
}
