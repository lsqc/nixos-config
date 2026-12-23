{

  inputs = {
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    wlmaker.url = "git+https://git.nya.vodka/lsqc/wlmaker-flake?ref=trunk";
    yuuri-nix.url = "git+https://git.nya.vodka/lsqc/yuuri-nix?ref=trunk";
    kirikae.url = "git+https://git.sr.ht/~xqtc/kirikae";
    disko.url = "github:nix-community/disko";

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    niri = {
      url = "github:sodiboo/niri-flake/very-refactor";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    helium = {
      url = "github:oxcl/nix-flake-helium-browser";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };

    nixos-hardware = {
      url = "github:nixos/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    aerothemeplasma-nix = {
      url = "github:nyakase/aerothemeplasma-nix/26.05";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  outputs =
    {
      self,
      nixpkgs-stable,
      nixpkgs-unstable,
      home-manager,
      nix-index-database,
      disko,
      agenix,
      helium,
      ...
    }@inputs:

    let
      system = "x86_64-linux";
      hosts = [
        "antlia"
        "t420"
        "t430"
        "t400"
      ];
      unstable = import nixpkgs-unstable { inherit system; };
      # stable = import nixpkgs-stable { inherit system; };

      user = {
        name = "lsqc";
        email = "lsqc@nya.vodka";
      };

      commonModules = [

        disko.nixosModules.disko
        agenix.nixosModules.default

        stableOverlayModule

        ./common
      ];

      commonHomeModules = with inputs; [
        {
          _module.args.inputs = inputs;
        }

        niri.homeModules.niri
        nix-index-database.homeModules.default
        helium.homeModules.default

        ./home/${user.name}
      ];

      hostModules = {
        antlia = [ inputs.aerothemeplasma-nix.nixosModules.aerothemeplasma-nix ];
      };

      stableOverlayModule = {
        nixpkgs.overlays = [
          (final: prev: {
            stable = import nixpkgs-stable {
              inherit (prev.stdenv.hostPlatform) system;
              config = prev.config;
            };
          })
        ];
      };

      homeModules = host: commonHomeModules ++ [ { host = unstable.lib.mkForce host; } ];
    in
    {
      nixosConfigurations = nixpkgs-unstable.lib.genAttrs hosts (
        host:
        nixpkgs-unstable.lib.nixosSystem {
          inherit system;

          specialArgs = {
            inherit user;
            inherit inputs;
            inherit host;
          };

          modules =
            commonModules
            ++ (hostModules.${host} or [ ])
            ++ [
              ./hosts/x86_64-linux/${host}
              ./hosts/x86_64-linux/${host}/disko.nix

              home-manager.nixosModules.home-manager
              {
                home-manager = {
                  users.${user.name}.imports = homeModules host;
                  useUserPackages = true;
                  backupFileExtension = "backup";
                  extraSpecialArgs = {
                    theme-settings = import ./home/lsqc/theme-settings.nix;
                    inherit user;
                  };
                };
              }
            ];
        }
      );
    };
}
