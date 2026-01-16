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
  services.upower.enable = true;
  security.pam.services.login.u2fAuth = true;
  services.fprintd.enable = true;
  services.fprintd.tod.enable = false; # Отключите, если было включено
}
