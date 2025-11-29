{ config, pkgs, ... }:
{
  services.flatpak.enable = true;
  
  services.zapret-discord-youtube = {
    enable = true;
    config = "general(ALT)";
  };

  # Display
  services.xserver.enable = false;
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  programs.niri.enable = true;
}
