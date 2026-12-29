{
  lib,
  pkgs,
  config,
  osConfig ? { },
  format ? "unknown",
  ...
}:
with lib;
with lib.frgd;
{
  frgd = {
    user = {
      enable = true;
      name = "justin";
    };

    cli-apps = {
      ai-tools = enabled;
      opencode = disabled;
      fish = enabled;
      neovim = enabled;
      home-manager = enabled;
      ranger = disabled;
      tmux = enabled;
      yazi = enabled;
    };

    tools = {
      git = enabled;
      direnv = enabled;
      misc = enabled;
    };
  };
}
