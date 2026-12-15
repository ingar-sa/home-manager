The following must be added to `/etc/nixos/configuration.nix` to enable flakes:

```nix
nix.settings.experimental-features = 
  [
    "nix-command"
    "flakes"
  ];
``` 
