{
  config,
  pkgs,
  inputs,
  ...
}:

let
  malevich = pkgs.fetchFromGitHub {
    owner = "lsqc";
    repo = "malevich";
    rev = "master";
    sha256 = "Z4eYhL/LW9Ll1d06JkD1eRQyhbaIHo7368AmZx0Qc4E=";
  };
in
{
  home.sessionVariables.DEFAULT_BROWSER = "${pkgs.firefox}/bin/firefox";

  programs.firefox = {

    configPath = "${config.xdg.configHome}/mozilla/firefox";

    enable = true;

    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DontCheckDefaultBrowser = true;
      DisablePocket = true;
      ExtensionSettings = {
        "uBlock0@raymondhill.net" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
        };
        "{d7742d87-e61d-4b78-b8a1-b469842139fa}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/vimium-ff/latest.xpi";
          installation_mode = "force_installed";
        };
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
          installation_mode = "force_installed";
        };
        "ifbb@ziad87.net" = {
          installation_mode = "force_installed";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ipvfoobarbaz/latest.xpi";
        };
      };
    };

    profiles.lsqc = {
      isDefault = true;
      extensions.packages = with inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}; [
        ublock-origin
        sponsorblock
        bitwarden
        user-agent-string-switcher
        darkreader
        vimium
        istilldontcareaboutcookies
        # ipvfoo
      ];

      bookmarks = {
        force = true;
        settings = [
          {
            toolbar = true;
            bookmarks = [
              {
                name = "home";
                bookmarks = [
                  {
                    name = "dashboard";
                    url = "https://λ.nya.vodka";
                  }
                  {
                    name = "git";
                    url = "https://git.nya.vodka";
                  }
                  {
                    name = "jellyfin";
                    url = "https://jellyfin.nya.vodka";
                  }
                  {
                    name = "flood";
                    url = "https://torrent.nya.vodka";
                  }
                  {
                    name = "grafana";
                    url = "https://grafana.pc.nya.vodka";
                  }
                  {
                    name = "influxdb";
                    url = "https://influxdb.pc.nya.vodka";
                  }
                  {
                    name = "kuma";
                    url = "https://status.nya.vodka";
                  }
                  {
                    name = "pve-alpha";
                    url = "https://alpha.lab.nya.vodka";
                  }
                  {
                    name = "pve-beta";
                    url = "https://beta.lab.nya.vodka";
                  }
                  {
                    name = "pve-gamma";
                    url = "https://gamma.lab.nya.vodka";
                  }
                  {
                    name = "pve-delta";
                    url = "https://delta.lab.nya.vodka";
                  }
                  {
                    name = "oauth";
                    url = "https://auth.nya.vodka";
                  }
                ];
              }
              {
                name = "dn42";
                bookmarks = [
                  {
                    name = "wiki";
                    url = "https://wiki.dn42";
                  }
                  {
                    name = "map";
                    url = "https://map.dn42";
                  }
                  {
                    name = "kioubit toolbox";
                    url = "https://dn42.g-load.eu/toolbox/";
                  }
                ];
              }
              {
                name = "yuuri";
                bookmarks = [
                  {
                    name = "Forgejo";
                    url = "${inputs.yuuri-nix.nixosConfigurations.forgejo.config.services.forgejo.settings.server.ROOT_URL
                    }";
                  }
                  {
                    name = "Grafana";
                    url = "${inputs.yuuri-nix.nixosConfigurations.monitoring.config.services.grafana.settings.server.root_url
                    }";
                  }
                  {
                    name = "Jellyfin";
                    url = "https://jellyfin.yuuri.nya.vodka";
                  }
                  {
                    name = "ntfy";
                    url = "${inputs.yuuri-nix.nixosConfigurations.monitoring.config.services.ntfy-sh.settings.base-url
                    }";
                  }
                ];
              }
              {
                name = "youtube";
                url = "https://youtube.com";
              }
              {
                name = "github";
                url = "https://github.com";
              }
            ];
          }
        ];
      };

      settings = {
        "privacy.donotttrackheader.enabled" = true;
        "layout.css.prefers-color-scheme.content-override" = 2;
        "browser.theme.content-theme" = "dark";
        "browser.theme.browser-theme" = "dark";
        "browser.newtabpage.activity-stream.showSponsored" = false;
        "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "sidebar.verticalTabs" = true;
        "sidebar.revamp" = true;
        "ui.systemUsesDarkTheme" = 1;
      };

      search = {
        force = true;

        engines = {
          nix-packages = {
            name = "Nix Packages";
            urls = [
              {
                template = "https://search.nixos.org/packages";
                params = [
                  {
                    name = "type";
                    value = "packages";
                  }
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];

            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            definedAliases = [ "@np" ];
          };

          nix-options = {
            name = "Nix Options";
            urls = [
              {
                template = "https://search.nixos.org/options";
                params = [
                  {
                    name = "type";
                    value = "options";
                  }
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];

            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            definedAliases = [ "@no" ];
          };

          nix-flakes = {
            name = "Nix Flakes";
            urls = [
              {
                template = "https://search.nixos.org/flakes";
                params = [
                  {
                    name = "type";
                    value = "flakes";
                  }
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];

            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            definedAliases = [ "@nf" ];
          };

          github-repositories = {
            name = "GitHub Repositories";
            urls = [
              {
                template = "https://github.com/search";
                params = [
                  {
                    name = "type";
                    value = "repositories";
                  }
                  {
                    name = "q";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];

            iconMapObj."16" = "https://github.com/favicon.ico";
            iconUpdateUrl = "https://github.com/favicon.ico";

            definedAliases = [ "@gr" ];
          };

          nixos-wiki = {
            name = "NixOS Wiki";
            urls = [
              {
                template = "https://wiki.nixos.org/w/index.php?search={searchTerms}";
              }
            ];
            iconMapObj."16" = "https://wiki.nixos.org/favicon.ico";
            definedAliases = [ "@nw" ];
          };

          freebsd-docs = {
            name = "FreeBSD Docs";
            urls = [
              {
                template = "https://docs.freebsd.org/search?DB=en&P={searchTerms}";
              }
            ];
            iconMapObj."16" = "https://docs.freebsd.org/favicon.ico";
            definedAliases = [ "@fd" ];
          };

          docs-rs = {
            name = "Docs.rs";
            urls = [
              {
                template = "https://docs.rs/releases/search";
                params = [
                  {
                    name = "query";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];

            iconMapObj."16" = "https://docs.rs/favicon.ico";
            definedAliases = [ "@rs" ];
          };

          nix-dev = {
            urls = [
              {
                template = "https://nix.dev/search.html";
                params = [
                  {
                    name = "q";
                    value = "{searchTerms}";
                  }
                ];
              }
            ];
            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            definedAliases = [ "@nd" ];
          };

          yt = {
            name = "YouTube";
            urls = [ { template = "https://youtube.com/search?q={searchTerms}"; } ];
            iconMapObj."16" = "https://youtube.com/favicon.ico";
            iconUpdateUrl = "https://youtube.com/favicon.ico";
            definedAliases = [ "@yt" ];
          };

          noogle = {
            name = "Noogle";
            urls = [ { template = "https://noogle.dev/q/?term={searchTerms}"; } ];
            iconMapObj."16" = "https://noogle.dev/favicon.ico";
            iconUpdateUrl = "https://noogle.dev/favicon.ico";
            definedAliases = [ "@ng" ];
          };

          rfc = {
            name = "RFCs";
            urls = [
              {
                template = "https://datatracker.ietf.org/doc/search?name={searchTerms}&sort=&rfcs=on&by=group&group=";
              }
            ];
            iconMapObj."16" = "https://static.ietf.org/dt/12.77.0/ietf/images/ietf-logo-nor.svg";
            iconUpdateUrl = "https://static.ietf.org/dt/12.77.0/ietf/images/ietf-logo-nor.svg";
            definedAliases = [ "@rfc" ];
          };
          google.metaData.alias = "@g";
        };
      };
    };
  };

  home.file."${config.xdg.configHome}/mozilla/firefox/lsqc/chrome" = {
    source = "${malevich}/chrome";
    recursive = true;
  };
}
