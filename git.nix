{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings.user.name = "Ingar S. Asheim";
    settings.user.email = "isa@applica.no";
  };
}
