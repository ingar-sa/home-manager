{ config, pkgs, ... }:

{
  imports = [ ./neovim.nix ];

  home = {
    username = "ingarsa";
    homeDirectory = "/home/ingarsa";
    stateVersion = "26.11"; # Do not change!

    packages = with pkgs;
      [
        # Development
        gdb
        clang-tools
        qemu_kvm # Maybe move into project flake

        # System utilities
        xclip          # X11 clipboard
        # wl-clipboard # Wayland clipboard

        # Fonts
        nerd-fonts.dejavu-sans-mono
      ];

    # file = {};
    # sessionVariables = {};
  };

  fonts = {
    fontconfig.enable = true;
  };

  services = {
    ssh-agent.enable = true;
  };

  programs = {
    home-manager.enable = true;

    tmux.enable = false; # TODO: Learn tmux
    fd.enable = true;
    fzf.enable = true;
    ripgrep-all.enable = true;

    bash = {
      enable = true;
      shellAliases = {
        confvim = "cd ~/.config/home-manager && nvim neovim.nix && cd -";
        confhome = "cd ~/.config/home-manager && nvim home.nix && cd -";
        confnix = "cd ~/.config/home-manager && nvim configuration.nix && cd -";
        rebuildhome = "home-manager switch --flake ~/.config/home-manager";
        rebuildnix = "nixos-rebuild switch --sudo";
      };
    };

    git = {
      enable = true;
      settings.user.name = "Ingar S. Asheim";
      settings.user.email = "isa@applica.no";
    };

    lazygit = {
      enable = true;
      settings.gui.nerdFontsVersion = "3";
    };

    ssh = {
      enable = true;
      enableDefaultConfig = false;

      settings = {
        "github.com" = {
          IdentityFile = "~/.ssh/id_ecdsa";
          IdentitiesOnly = true;
        };

        "*" = {
          ForwardAgent = false;
          AddKeysToAgent = "no";
          Compression = false;
          ServerAliveInterval = 0;
          ServerAliveCountMax = 3;
          HashKnownHosts = false;
          UserKnownHostsFile = "~/.ssh/known_hosts";
          ControlMaster = "no";
          ControlPath = "~/.ssh/master-%r@%n:%p";
          ControlPersist = "no";
        };
      };
    };
  };
}
