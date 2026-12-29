{
  config,
  lib,
  modulesPath,
  pkgs,
  ...
}:
with lib;
with lib.frgd;
{
  imports = [
    (modulesPath + "/virtualisation/proxmox-lxc.nix")
  ];

  sops.secrets.bookorbit_env = { };

  services.bookorbit = {
    enable = true;
    group = "booklibrary";
    environment.PORT = 3000;
    environment.OIDC_ALLOW_LOCAL_ISSUERS = "true";
    environmentFile = config.sops.secrets.bookorbit_env.path;
    createDatabaseLocally = true;
    openFirewall = false;
  };

  users.groups.booklibrary = { };

  systemd.services = {
    bookorbit.serviceConfig = {
      UMask = lib.mkForce "0007";
      ReadOnlyPaths = [ "/books/metadata.db" ];
    };
    bookorbit-migrate.serviceConfig.InaccessiblePaths = [ "/books" ];
  };

  # Enable networking
  services.caddy = {
    enable = true;
    virtualHosts = {
      "books.fluffy-rooster.ts.net:8443" = {
        extraConfig = ''
          @device_clients path /api/v1/opds* /api/v1/koreader* /api/v1/kobo/* /api/v3/* /api/UserStorage/*
          handle @device_clients {
            reverse_proxy 127.0.0.1:3000
          }
          handle {
            forward_auth unix//run/tailscale-nginx-auth/tailscale-nginx-auth.sock {
              uri /auth
              header_up Remote-Addr {remote_host}
              header_up Remote-Port {remote_port}
              header_up Original-URI {uri}
              copy_headers {
                Tailscale-User>X-Webauth-User
                Tailscale-Name>X-Webauth-Name
                Tailscale-Login>X-Webauth-Login
                Tailscale-Tailnet>X-Webauth-Tailnet
                Tailscale-Profile-Picture>X-Webauth-Profile-Picture
              }
            }
            reverse_proxy 127.0.0.1:3000
          }
        '';
      };
    };
  };

  services.calibre-web.enable = false;

  environment.systemPackages = with pkgs; [
    calibre
    neovim
  ];

  frgd = {
    nix = enabled;
    archetypes.lxc = enabled;
    virtualization.docker = enabled;
    services = {
      tailscale.tailscaleAuth = enabled;
    };
  };
}
