{ config, pkgs, inputs, ... }:
{
  imports = [
    ./core.nix
    ./hardware.nix
    ./network.nix
    ./services.nix
    ./users.nix
    ./sddm-theme.nix
  ];
}
