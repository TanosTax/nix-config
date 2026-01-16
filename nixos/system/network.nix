{ config, pkgs, ... }:
{
  networking.networkmanager.enable = true;
  services.openssh.enable = true;
	
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 22 80 443 27015 27036 27037 ];
    allowedUDPPorts = [ 10400 10401 27015 27036 ];
    allowPing = true;
  };
}
