{
  lib,
  config,
  pkgs,
  inputs,
  ...
}:
with lib;
with lib.frgd;
{
  imports = [ inputs.kindle-sync.homeModules.default ];

  frgd = {
    user = {
      enable = true;
      name = "justin";
    };

    suites.common = enabled;

    security = {
      sops = {
        enable = true;
      };
    };

    cli-apps = {
      cliflux = enabled;
      herdr = enabled;
      opencode = {
        enable = true;
        caveman.enable = true;
        opencodeGo.enable = true;
      };
      # tmux = enabled;
      local-scripts = enabled;
    };

    tools = {
      git = {
        enable = true;
        internalGitKey = true;
      };
      misc = enabled;
    };
  };

  programs.outl = {
    enable = true;
    services.sync = {
      enable = true;
      workspace = "/home/justin/outl";
    };
  };

  # Kindle highlights -> the `notes` space of the SilverBullet server
  # (services.silverbullet.spaceDir = /home/justin/silverbullet-spaces is the
  # server root; each space nests under spaces/). Fetcher writes
  # <space>/.kindle/kindle-highlights.json on a 30min timer; the Space Lua
  # library page (Library/user/KindleSync.md) renders pages on `Kindle: Sync`.
  # Amazon cookies: operator-managed flat JSON at the module default
  # ~/.config/kindle-sync/cookies.json on notes (rotating session credential,
  # refreshed by hand; no sops round-trip).
  programs.kindle-sync = {
    enable = true;
    package = inputs.kindle-sync.packages.${pkgs.system}.default;
    spaceDir = "/home/justin/silverbullet-spaces/spaces/notes";
  };
}
