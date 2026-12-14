{ config, pkgs, ... }:

{
  imports =
    [
      ./neovim.nix
      ./ssh.nix
      ./git.nix
      ./bash.nix
    ];

  home = {
    username = "ingarsa";
    homeDirectory = "/home/ingarsa";
    stateVersion = "26.11"; # Do not change!

    packages = with pkgs;
      [
        gdb
      ];

    file = {
    };

    sessionVariables = {
    };
  };

  programs = {
    home-manager.enable = true;

    tmux.enable = false; # TODO: Learn tmux
    fd.enable = true;
    fzf.enable = true;
    ripgrep-all.enable = true;
    lazygit.enable = true;
  };
}
