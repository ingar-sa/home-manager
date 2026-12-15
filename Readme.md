# Installation

1. `sudo nano /etc/nixos/configuration.nix`:
```nix
nix.settings.experimental-features = 
  [
    "nix-command"
    "flakes"
  ];
``` 
2. `nix-shell -p git`
3. `mkdir -p ~/.config; git clone https://github.com/ingar-sa/home-manager.git ~/.config/; exit`
4. Change `ingarsa` to the current user's name (including in the commands in 6. and 7.)
5. Change `x86_64-linux` to the current system type
6. `nix run home-manager/master -- switch -b backup --flake ~/.config/home-manager#ingarsa`
7. `home-manager switch --flake ~/.config/home-manager#ingarsa`
