{
  lib,
  pkgs,
  inputs,
  ...
}:
with lib;
with lib.frgd;
{
  imports = [
    inputs.tether.nixosModules.default
    # Include the results of the hardware scan.
    ./hardware.nix
  ];

  # Enable fingerprint reader.
  # services.open-fprintd.enable = true;
  # services.python-validity.enable = true;
  services.blueman.enable = true;
  hardware.bluetooth.enable = true; # enables support for Bluetooth
  hardware.bluetooth.powerOnBoot = true;

  programs.tether = {
    enable = true;
    service.enable = true;
    wifi = {
      enable = true;
      openFirewall = true;
    };
    bluetooth = {
      enable = true;
      adapters = [ "hci0" ];
    };
    extensions = [ "firefox" "chromium" ];
  };

  services.flatpak.enable = true;

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;
  };

  environment.systemPackages = with pkgs; [
    openscad
    wezterm
    alacritty
    lswt
    waylevel
    frgd.numara
    cifs-utils
    remmina
    wl-clipboard
    inkscape
    frgd.wakeonlan_script
    frgd.numara
    # stable-pkgs.cura
    # slic3r
    # super-slicer
    cura-appimage
    libation
    audible-cli
    devenv
    localsend
    jocalsend
    omp
    inputs.nixcraft.packages.${pkgs.stdenv.hostPlatform.system}.pdfcraft
  ];
  frgd = {
    # Remote desktop — p5810 has no SSH access. Build locally, pull the
    # config from the result symlink.
    nr.command = "build";
    nix = enabled;
    system = {
      fonts = {
        enable = true;
      };
      #zfs = {
      #  enable = true;
      #};
      boot = {
        enable = true;
        efi = true;
      };
    };
    apps = {
      # element = enabled;
      signal = enabled;
      steam = enabled;
    };
    security = {
      sops = {
        enable = true;
      };
    };
    archetypes = {
      workstation = enabled;
    };
    suites = {
      desktop = {
        enable = true;
        # cosmic = true;
        plasma = true;
      };
    };
  };
}
