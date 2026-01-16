{ config, pkgs, inputs, ... }:
{
  home.username = "blur";
  home.homeDirectory = "/home/blur";
  home.stateVersion = "25.11";

  # Пакеты пользователя
  home.packages = with pkgs; [
    # Терминал и утилиты
    noctalia-shell
    cool-retro-term
    eza
    kitty
    bat
    fzf
    wget
    git
    unzip
    fish
    inputs.matugen.packages.${pkgs.system}.default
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

    # git
    programs.git = {
    enable = true;
    settings = {
	user = {
	   name = "TanosTax";
	   email = "slarkrubick@gmail.com";
	};
    };
    # Updated to use programs.git.settings in nixpkgs-unstable
    };


  # Включить home-manager
  programs.home-manager.enable = true;
}
