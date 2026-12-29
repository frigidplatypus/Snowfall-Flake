{ lib, pkgs, ... }:
with lib;
with lib.frgd;
{
  home.packages = [ pkgs.aerion ];

  frgd = {
    user = {
      enable = true;
      name = "justin";
    };
    apps = {
      kitty = enabled;
      # logseq = enabled;
      obsidian = enabled;
      ghostty = enabled;
    };
    suites.common = {
      enable = true;
    };
    services = {
      espanso = enabled;
    };
    cli-apps = {
      zoxide = enabled;
      neovim = enabled;
      home-manager = enabled;
      ranger = enabled;
      fish = enabled;
      opencode = enabled;
    };

    security = {
      sops = enabled;
    };

    tools = {
      git = {
        enable = true;
        internalGitKey = true;
      };
      ssh = enabled;
      lsd = enabled;
    };
  };

  programs.outl = {
    enable = true;
    # Desktop disabled: outl's `outl-desktop`(-dev) builds reference
    # `openssl_3`, removed from nixpkgs as EOL (2026-09-17).
    installDesktop = false;
  };
}
