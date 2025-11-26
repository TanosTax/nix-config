{ config, pkgs, ... }:
{
  users.users.zatopik = {
    isNormalUser = true;
    description = "zatopik";
    extraGroups = [ "networkmanager" "wheel" "video" "audio" ];
  };
}
