{
  lib,
  modulesPath,
  config,
  ...
}:
with lib;
with lib.frgd;
{
  imports = [
    (modulesPath + "/virtualisation/proxmox-lxc.nix")
  ];

  # Keep OIDC client credentials out of the Nix store. This file is also sourced by paperless-manage.
  sops.secrets.paperless_tsidp_provider_env = {
    owner = config.services.paperless.user;
    group = config.services.paperless.group;
    mode = "0400";
    restartUnits = [
      "paperless-consumer.service"
      "paperless-scheduler.service"
      "paperless-task-queue.service"
      "paperless-web.service"
    ];
  };

  services.caddy = {
    enable = true;
    logFormat = "level DEBUG";
    virtualHosts = {
      "documents.${tailnet}" = {
        extraConfig = ''

            reverse_proxy http://127.0.0.1:28981{
               # Standard reverse proxy headers go INSIDE the reverse_proxy block
               header_up Host {host}
               header_up X-Forwarded-Proto {scheme}
               header_up X-Real-IP {remote_host}
               header_up X-Forwarded-For {remote_host}
            }

          encode gzip
        '';
      };
    };
  };

  services.stirling-pdf = enabled;

  services.paperless = {
    enable = true;
    passwordFile = config.sops.secrets.justin_password.path;
    environmentFile = config.sops.secrets.paperless_tsidp_provider_env.path;
    domain = "documents.${tailnet}";
    settings = {
      PAPERLESS_URL = "https://documents.${tailnet}";
      PAPERLESS_TRUSTED_PROXIES = "127.0.0.1 ::1";
      PAPERLESS_LOGGING_LEVEL = "DEBUG";
      # Authentication settings for OIDC
      PAPERLESS_AUTHENTICATION_BACKENDS = "django.contrib.auth.backends.ModelBackend,allauth.account.auth_backends.AuthenticationBackend";

      # Required apps for social authentication - must be comma-separated strings, not a list
      # Note: We only need to add providers that aren't already included in Paperless-ngx's base configuration
      PAPERLESS_APPS = "allauth.socialaccount.providers.openid_connect";

      # Site ID required by django-allauth
      PAPERLESS_SITE_ID = 1;

      # OIDC user signup settings according to Paperless-ngx docs
      PAPERLESS_SOCIALACCOUNT_AUTO_SIGNUP = "true";
      PAPERLESS_SOCIALACCOUNT_ALLOW_SIGNUPS = "true";

      # Optional: Set newly created users to be active by default
      PAPERLESS_AUTO_LOGIN_AFTER_SIGNUP = "true";

    };
  };

  frgd = {
    nix = enabled;
    archetypes.lxc = enabled;
    tools.git = enabled;
    security.sops = enabled;
    services = {
      borgmatic = {
        enable = true;
        autoInit.enable = true;
        directories = [ "/var/lib/paperless" ];
        repositories = [ "ssh://d9h4up4b@d9h4up4b.repo.borgbase.com/./repo" ];
        retention.keepYearly = 2;
        schedule.time = "02:30:00";
        notifications.pushover = {
          enable = true;
          apiToken = "aphv2rpofwt7uco51vn672hfkfvagn";
          userKey = "ub1izqc8tz9ps35nhnvt5zznqdsmav";
          onError = true;
        };
      };
      tailscale.tailscaleAuth = enabled;
      samba = {
        enable = true;
        shares = {
          paperless = {
            path = "${config.services.paperless.dataDir}/consume";
            browseable = true;
            public = false;
            extra-config = {
              # "create mask" = "0644";
              # "directory mask" = "0755";
              "force group" = config.services.paperless.user;
              "force user" = config.services.paperless.user;
              "write list" = "justin paperless paperless upload @${config.services.paperless.user}";
              "valid users" = "justin paperless paperless upload @${config.services.paperless.user}";
              "inherit permissions" = "yes";
            };
          };
        };
      };
    };
  };
}
