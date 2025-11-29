{ config, pkgs, inputs, ... }:
{
  # Драйверы для AMD Radeon HD 8570 (Oland)
  services.xserver.videoDrivers = [ "amdgpu" ];  # или "radeon" если будут проблемы

  # Ускоренная графика AMD
   hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  hardware.amdgpu = {
    # Загрузка драйвера на ранней стадии загрузки (устраняет мерцание)
    initrd.enable = true;
    # Включение поддержки для карт Sea Islands (CIK), к которым относится R7 240
    legacySupport.enable = true;
  };
  #систменые пакеты
    environment.systemPackages = with pkgs; [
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
	inputs.noctalia.packages.${system}.default
	inputs.quickshell.packages.${system}.default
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


  #steam

  programs = {
    steam = {
      enable = true;
      gamescopeSession.enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      extraCompatPackages = [ pkgs.proton-ge-bin ];

      # Enable Steam Input for controller support
      package = pkgs.steam.override {
        extraPkgs =
          pkgs: with pkgs; [
            # Controller support libraries
            libusb1
            udev
            SDL2

            # Additional libraries for better compatibility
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

            # Fix for Xwayland symbol errors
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
