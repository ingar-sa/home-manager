{ config, pkgs, ... }:

{
  virtualisation.docker = {
    enable = false;
    rootless = {
      enable = true;
      setSocketVariable = true;
    };
  };

  boot.kernel.sysctl = {
    "net.ipv4.conf.eth0.forwarding" = 1;
  };

  networking = {
    firewall = {
      enable = true;
      allowedTCPPorts = [ 80 8000 53 5300 ];	
      allowedUDPPorts = [ 53 5300 ];
      extraCommands = ''
        iptables -A PREROUTING -t nat -i eth0 -p TCP --dport 80 -j REDIRECT --to-port 8000
        iptables -A PREROUTING -t nat -i eth0 -p TCP --dport 53 -j REDIRECT --to-port 5300
        iptables -A PREROUTING -t nat -i eth0 -p UDP --dport 53 -j REDIRECT --to-port 5300
      '';
    };
  };
}
