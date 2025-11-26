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
	inputs.noctalia.packages.${system}.default
	inputs.quickshell.packages.${system}.default
    ];

  # Звук
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
}
