{ config, pkgs, inputs, ... }:
{
  # Драйверы для AMD Radeon HD 8570 (Oland)
  services.xserver.videoDrivers = [ "amdgpu" ];

  # Ускоренная графика AMD
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  
  hardware.amdgpu = {
    initrd.enable = true;
    legacySupport.enable = true;
  };
  
  # Системные пакеты
  environment.systemPackages = with pkgs; [
    qt6.qtmultimedia
    qt6.qtbase
    qt6.qttools
    appimage-run
    steamcmd
    gamescope
    protonup-qt
    libdrm
    libGL
    libpulseaudio
    libva
    libvdpau
    mesa
    mesa-demos
    vulkan-loader
    steam
    xwayland
    xwayland-satellite
    gdu
    duf
    lshw
    cmatrix
    steam-run
    steam-unwrapped
    xdg-desktop-portal
    ffmpeg
    xdg-desktop-portal-gtk
  ];
  
  fonts.packages = with pkgs; [
    fira-code
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    d2coding
    font-awesome
  ];

  # Steam
  programs = {
    steam = {
      enable = true;
      gamescopeSession.enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      extraCompatPackages = [ pkgs.proton-ge-bin ];

      package = pkgs.steam.override {
        extraPkgs =
          pkgs: with pkgs; [
            libusb1
            udev
            SDL2
            xorg.libXcursor
            xorg.libXi
            xorg.libXinerama
            xorg.libXScrnSaver
            xorg.libXcomposite
            xorg.libXdamage
            xorg.libXrender
            xorg.libXext
            libvdpau
            xorg.libXrandr
            libkrb5
            keyutils
          ];
      };
    };
  };

  # Звук
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
}
