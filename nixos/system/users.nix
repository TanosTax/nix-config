{ config, pkgs, ... }:
{
  users.users.blur = {
    isNormalUser = true;
    description = "blur";
    extraGroups = [ "networkmanager" "wheel" "video" "audio" ];
  };
}
