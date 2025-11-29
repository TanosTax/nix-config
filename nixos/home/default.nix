{ config, pkgs, inputs, ... }:
{
  home.username = "zatopik";
  home.homeDirectory = "/home/zatopik";
  home.stateVersion = "25.05";

  # Пакеты пользователя
  home.packages = with pkgs; [
    # Терминал и утилиты
    kitty
    eza
    bat
    fzf
    wget
    git
    unzip
    fish
    inputs.matugen.packages.${system}.default
    cava
    pywal
    pywalfox-native
    imagemagick
    swww
    mpvpaper
    networkmanager
    gpu-screen-recorder
    brightnessctl
    # Браузер
    firefox
    
    # Рабочий стол
    waybar
    wl-clipboard
    dunst
    tofi
    fastfetch
    pipes
    bonsai
    clock-rs
    # Редакторы
    vscode
   # kate
    micro
    neovim
    
    # Разное
    vesktop
    rust-motd
    
    # Для Vesktop
    libappindicator
    libdbusmenu
    
    # Для диагностики
    pciutils
    nautilus
  ];

  # Настройки bash
  programs.bash = {
    enable = true;
    shellAliases = {
      ll = "eza -l";
      la = "eza -la";
      update = "sudo nixos-rebuild switch --flake ~/.config/nixos";
      cfg = "micro ~/.config/nixos";
    };
  };
    programs.git = {
    enable = true;
    # Updated to use programs.git.settings in nixpkgs-unstable
    };


  # Включить home-manager
  programs.home-manager.enable = true;
}
