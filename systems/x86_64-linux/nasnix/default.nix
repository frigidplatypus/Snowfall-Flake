{ lib, pkgs, ... }:
with lib;
with lib.frgd;
{
  imports = [
    ./hardware.nix
    ./disko.nix
  ];

  environment.systemPackages = with pkgs; [
    (fclones.overrideAttrs (old: {
      # The build sandbox lacks xattr support and fails the HDD-order fixture.
      checkFlags = old.checkFlags ++ [
        "--skip=reflink::test::test_reflink_command_fills_file_with_content_not_ioctl_linux"
        "--skip=reflink::test::test_reflink_command_works_with_files_too_large_anyos"
        "--skip=group::test::test_rehash_processes_files_in_location_order_on_hdd"
      ];
    }))
  ];

  networking = {
    networkmanager.enable = true;
    hostId = "358bebb3";
    interfaces.eno1.ipv4.addresses = [
      {
        address = "192.168.0.6";
        prefixLength = 24;
      }
    ];
    defaultGateway = "192.168.0.1";
    nameservers = [ "192.168.0.1" ];
    bridges."br0".interfaces = [ "enp1s1" ];
    interfaces."br0".useDHCP = true;
  };

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.zfs.extraPools = [ "storage" ];
  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs.forceImportRoot = true;

  hardware.graphics.enable = true;

  fonts.packages = with pkgs; [ source-code-pro ];

  services.kmscon = {
    enable = true;
    config = {
      font-name = "Source Code Pro";
      font-size = 14;
      hwaccel = true;
      xkb-layout = "us";
    };
  };

  services = {
    zfs.autoScrub = enabled;
    nfs.server.enable = true;
    immich = {
      enable = true;
      mediaLocation = "/storage/immich";
      host = "127.0.0.1";
      settings.server.externalDomain = "https://photos.${tailnet}";
    };
  };
  systemd.tmpfiles.rules = [ "d /storage/immich 0700 immich immich -" ];
  # Gunicorn stores its control socket under HOME; /var/empty is not writable.
  systemd.services.immich-machine-learning.environment.HOME = "/var/cache/immich";
  networking.firewall.enable = false;
  frgd = {
    nix = enabled;
    security.sops = enabled;
    archetypes.server = enabled;
    services.jellyfin = enabled;

    services = {
      beszel-agent = enabled;
      caddy-proxy = {
        enable = true;
        hosts = {
          dns = {
            hostname = "nasnix.${tailnet}";
            backendAddress = "http://127.0.0.1:8000";
            useTailnet = true;
            extraConfig = "encode gzip";
          };
          romm = {
            hostname = "romm.wc-12.com";
            backendAddress = "http://127.0.0.1:8000";
            extraConfig = "encode gzip";
          };
        };
      };
      tailscale.autoconnect = enabled;
      netdata = enabled;
      samba = {
        enable = true;
        shares = {
          ROMS = {
            path = "/storage/ROMs";
            public = true;
          };
          media = {
            path = "/storage/plex";
            public = true;
          };
        };
      };
    };
    virtualization = {
      docker = enabled;
      libvirtd = enabled;
    };
    system = {
      zfs = {
        enable = true;
        pools = [ "storage" ];
        auto-snapshot = enabled;
      };
    };
  };
}
