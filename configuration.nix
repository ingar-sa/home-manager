{ config, pkgs, ... }:

{
  imports = [ /etc/nixos/hardware-configuration.nix ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  boot = {
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
    # binfmt.emulatedSystems = [ "aarch64-linux" "riscv64-linux" ];
  };

  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
  };

  time.timeZone = "Europe/Oslo";
  i18n.defaultLocale = "en_US.UTF-8";

  services.xserver = {
    enable = true;
    displayManager.lightdm.enable = true;
    desktopManager.xfce.enable = true;
    xkb = {
      layout = "us";
      variant = "";
    };
  };

  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  users.users."ingarsa" = {
    isNormalUser = true;
    linger = true;
    description = "Ingar Solveigson Asheim";
    extraGroups = [ "networkmanager" "wheel" "libvirtd" ];
  };

  systemd.tmpfiles.rules = [ "L+ /var/lib/qemu/firmware - - - - ${pkgs.qemu}/share/qemu/firmware" ];
  virtualisation = {
      libvirtd.enable = true;

      docker = {
        enable = false;
        rootless = {
          enable = true;
          setSocketVariable = true;
        };
      };
  };

  nixpkgs.config.allowUnfree = true;

  programs = {
      firefox.enable = true;
      virt-manager.enable = true;
  };

  system.stateVersion = "26.11";
}
