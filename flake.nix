{
  description = "My NixOS / nix-darwin / nixos-generators systems";

  inputs = {
    # Example: Referencing Determinate Systems' flake for their tooling or nixpkgs
    # Use the official Determinate Systems flake from GitHub. This provides
    # a patched nixpkgs and NixOS modules (nixosModules.default) we can import.
    determinate = {
      url = "github:DeterminateSystems/determinate";
    };

    # This is your standard nixpkgs input, which you might use to import packages
    # If you *don't* want the patched nixpkgs, this should be a standard reference
    # nixpkgs.follows = "determinate/nixpkgs"; # <--- This line is key if you want their nixpkgs version

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    # nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0.1";
    # nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";

    stable-nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/*";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # stable-home-manager = {
    #   url = "github:nix-community/home-manager/release-24.05";
    #   inputs.nixpkgs.follows = "stable-nixpkgs";
    # };
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    # darwin = {
    #   url = "github:LnL7/nix-darwin/master";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    snowfall-lib = {
      url = "github:anntnzrb/snowfall-lib";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-generators = {
      url = "github:nix-community/nixos-generators";
    };

    sops-nix.url = "github:Mic92/sops-nix";
    deploy-rs = {
      url = "github:serokell/deploy-rs";
    };
    nixos-hardware.url = "github:NixOS/nixos-hardware";
    disko = {
      url = "github:nix-community/disko";
    };
    nix-colors.url = "github:misterio77/nix-colors";
    # agenix.url = "github:yaxitech/ragenix";
    # Omit inputs.nixpkgs.follows so each flake keeps its own nixpkgs pin
    # (better binary cache hits / self-contained dependency graph)
    neovim.url = "github:frigidplatypus/neovim";
    neovim_notes.url = "github:frigidplatypus/neovim_notes";

    golink.url = "github:tailscale/golink";
    tclip.url = "github:tailscale-dev/tclip";
    # vscode-server = {
    #   url = "github:nix-community/nixos-vscode-server";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    wifitui.url = "github:shazow/wifitui";

    hyprlock = {
      url = "github:hyprwm/hyprlock";
    };

    hermes = {
      url = "github:nousresearch/hermes-agent";
    };

    hermes-webui = {
      url = "github:nesquena/hermes-webui";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Enable fingerprint reader for T480
    # nixos-06cb-009a-fingerprint-sensor = {
    #   url = "github:ahbnr/nixos-06cb-009a-fingerprint-sensor";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    html-to-markdown = {
      url = "github:frigidplatypus/html-to-markdown";
    };

    email-to-miniflux = {
      url = "git+https://git.fluffy-rooster.ts.net/justin/email-to-miniflux";
    };

    nr = {
      url = "git+https://git.fluffy-rooster.ts.net/FRGD/nr";
    };

    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      # Must share our glibc: the input's own nixpkgs pin builds against an
      # older glibc, so dlopen of the system mesa (via glvnd) fails with
      # "version GLIBC_2.4x not found" and EGL init dies.
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      # Keep follows = "nixpkgs". Omitting it hits noctalia.cachix but
      # builds against a different glibc than the system mesa, which breaks
      # eglGetDisplay at runtime.
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # TelltaleDNS: fork of paimonsoror/telltaledns carrying the NixOS module
    # + flake (nixosModules.telltale, overlay telltale). Source build against
    # its own nixpkgs pin; racknerd consumes module + package from here.
    telltale = {
      url = "github:frigidplatypus/telltaledns";
    };

    # Kindle highlights -> SilverBullet: fetcher + installer (bin/kindle_*),
    # Space Lua library page, and the programs.kindle-sync home module.
    # Source build on its own nixpkgs pin.
    kindle-sync = {
      url = "github:frigidplatypus/silverbullet-kindle-sync";
    };

    outl = {
      url = "github:outlmd/outl";
    };

    paperless-cli = {
      url = "github:frigidplatypus/paperless-cli";
    };

    tether = {
      url = "github:zackb/tether";
    };

    go-to-sleep = {
      url = "git+https://git.fluffy-rooster.ts.net/FRGD/go-to-sleep";
    };

    tailor = {
      url = "github:wimpysworld/tailor";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    caveman = {
      url = "github:JuliusBrussee/caveman";
      flake = false;
    };

    bedrock-on-linux = {
      url = "github:Wyze3306/BedrockOnLinux";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sparkyfitness = {
      url = "github:CodeWithCJ/SparkyFitness";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Packaging flake for storytold's *craft apps (pure-Rust PDF/image/CAD
    # tools). pdfcraft exposed as packages.<system>.pdfcraft. Pins its own
    # nixpkgs (unstable) to get rustc >= 1.95.
    nixcraft = {
      url = "github:Biaogo/nixcraft";
    };
  };

  outputs =
    inputs:
    let
      lib = inputs.snowfall-lib.mkLib {
        inherit inputs;

        src = ./.;
        flakeRoot = inputs.self.outPath;

        snowfall = {
          meta = {
            name = "frgd";
            title = "Frigid Platypus";
          };

          namespace = "frgd";
        };
      };
    in
    lib.mkFlake {
      supportedSystems = [ "x86_64-linux" ];

      nixConfig = {
        extra-substituters = [
          "https://noctalia.cachix.org"
          "https://outl.cachix.org"
        ];
        extra-trusted-public-keys = [
          "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
          "outl.cachix.org-1:xHVg/Xb+czttv9YGNHVlyi2YDZu/XAPQK1o2OUgjuqg="
        ];
      };

      channels-config = {
        allowUnfree = true;
        permittedInsecurePackages = [
          "ventoy-1.1.12"
          "openclaw-2026.4.22"
          "electron-39.8.10"
          "pnpm-9.15.9"
        ];
      };
      overlays = [

        inputs.neovim.overlays.default
        inputs.neovim_notes.overlays.default

        (final: prev: {
          frgd = (prev.frgd or { }) // {
            html-to-markdown =
              inputs.html-to-markdown.packages.${final.stdenv.hostPlatform.system}.html-to-markdown;
          };
        })

        (final: prev: {
          nr = inputs.nr.packages.${final.stdenv.hostPlatform.system}.default;
        })
      ];

      # systems.modules.darwin = [
      #   inputs.home-manager.darwinModules.home-manager
      # ];

      systems.modules.nixos = [
        inputs.home-manager.nixosModules.home-manager
        inputs.sops-nix.nixosModules.sops
        # brp.nixosModules.default
        # bible-reading-plan.nixosModules.default
        inputs.disko.nixosModules.default
        inputs.golink.nixosModules.default
        # inputs.vscode-server.nixosModules.default
        inputs.determinate.nixosModules.default
        inputs.nix-index-database.nixosModules.nix-index
        inputs.nix-flatpak.nixosModules.nix-flatpak
        inputs.email-to-miniflux.nixosModules.emailToMiniflux
        inputs.hermes.nixosModules.default
        inputs.hermes-webui.nixosModules.default
        inputs.noctalia-greeter.nixosModules.default
      ];

      homes.modules = [
        inputs.sops-nix.homeManagerModules.sops
        inputs.nix-index-database.homeModules.nix-index
        inputs.nix-flatpak.homeManagerModules.nix-flatpak
        inputs.outl.homeManagerModules.default
        inputs.go-to-sleep.homeModules.default
      ];

      deploy = lib.mkDeploy { inherit (inputs) self; };

      checks = builtins.mapAttrs (system: deploy-lib: deploy-lib.deployChecks inputs.self.deploy) (
        lib.filterAttrs (
          system: _:
          builtins.elem system [
            "x86_64-linux"
          ]
        ) inputs.deploy-rs.lib
      );

      # homes.modules = with inputs; [ sops-nix.homeManagerModules.sops ];

      systems.hosts.surface.modules = [
        inputs.nixos-hardware.nixosModules.microsoft-surface-common

        (
          { config, pkgs, ... }:
          {
            environment.systemPackages = [
              inputs.bedrock-on-linux.packages.x86_64-linux.default
            ];
          }
        )

        # Enable Determinate on this host. This is a minimal module that sets
        # the determinate.enable option to true. If you want to customize more
        # determinate options per-host, add them here.
        (
          { config, pkgs, ... }:
          {
            determinate.enable = true;
          }
        )
        (
          { config, pkgs, ... }:
          {
            nix.settings = {
              extra-substituters = [ "https://noctalia.cachix.org" ];
              extra-trusted-public-keys = [
                "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
              ];
            };
          }
        )
      ];
    };
}
