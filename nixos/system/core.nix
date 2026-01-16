{ config, pkgs, ... }:
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.blacklistedKernelModules = [ "radeon" ];
  boot.kernelParams = [
    "radeon.cik_support=0" # Отключить поддержку CIK в драйвере radeon
    "amdgpu.cik_support=1" # Включить поддержку CIK в драйвере amdgpu
  ];
  nix.settings.experimental-features = ["nix-command" "flakes"];	
  networking.hostName = "nixos";
  
  time.timeZone = "Europe/Moscow";
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  services.xserver.xkb.layout = "us";
  
  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "25.11";
}
