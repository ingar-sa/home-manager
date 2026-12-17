{ config, pkgs, ... }:

{
  imports =
    [
      /etc/nixos/hardware-configuration.nix

      ./modules/docker.nix
      ./modules/vm.nix
    ];

  users = {
    users."ingarsa" = {
      isNormalUser = true;
      linger = true;
      description = "Ingar Solveigson Asheim";
      extraGroups = [ "networkmanager" "wheel" ];
    };
  };

  programs = {
    firefox.enable = true;
  };

  nix = {
    settings.experimental-features = [ "nix-command" "flakes" ];
  };

  # nixpkgs = {
  #   config.allowUnfree = true;
  # };

  boot = {
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
  };

  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
  };

  time = {
    timeZone = "Europe/Oslo";
  };

  i18n = {
    defaultLocale = "en_US.UTF-8";
  };

  security = {
    rtkit.enable = true;
  };

  services = {
    xserver = {
      enable = true;
      displayManager.lightdm.enable = true;
      desktopManager.xfce.enable = true;
      xkb = {
        layout = "us";
        variant = "";
      };
    };

    printing.enable = true;
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
  };

  system = {
    stateVersion = "26.11";
  };
}
