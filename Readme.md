# Installation

1. `mkdir -p ~/.config && nix-shell -p git`
2. `git clone https://github.com/ingar-sa/home-manager.git ~/.config/ && exit`
3. `sudo && cp /etc/nixos/configuration.nix ~/.config/home-manager/configuration.nix.backup && rm /etc/nixos/configuration.nix && ln -s ~/.config/home-manager/configuration.nix /etc/nixos/configuration.nix`
4. In all files (and subsequent commands), change `ingarsa` to the current username and `x86_64-linux` to the current system architecture
5. `nixos-rebuild switch --sudo && nix run home-manager/master -- switch -b backup --flake ~/.config/home-manager#ingarsa && home-manager switch --flake ~/.config/home-manager#ingarsa`
