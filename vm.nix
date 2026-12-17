{ config, pkgs, ... }:

{
  # boot.binfmt.emulatedSystems = [ "aarch64-linux" "riscv64-linux" ];
  systemd = {
    tmpfiles.rules = [ "L+ /var/lib/qemu/firmware - - - - ${pkgs.qemu}/share/qemu/firmware" ];
  };

  virtualisation = {
    libvirtd.enable = true;
  };

  programs = {
    virt-manager.enable = true;
  };

  users.users."ingarsa" = {
    extraGroups = [ "libvirtd" ];
    packages = with pkgs; [ qemu_kvm ];
  };
}
