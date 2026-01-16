{ config, pkgs, ... }:

let
  mysddm = pkgs.stdenv.mkDerivation {
    name = "astronaut-theme";
    src = pkgs.fetchFromGitHub {
      owner = "TanosTax";
      repo = "sddm-astronaut-theme";
      rev = "master";
      sha256 = "sha256-RIR6+0064WPodPjZ9HS78N/92HH43Vr0gIeH/RvxvSg=";
      fetchSubmodules = false;
    };
    installPhase = ''
      mkdir -p $out/share/sddm/themes/astronaut-theme
      cp -r ./* $out/share/sddm/themes/astronaut-theme/
    '';
  };
in
{
  services.displayManager.sddm = {
    package = pkgs.kdePackages.sddm;
    enable = true;
    theme = "astronaut-theme";
    wayland.enable = true;
    
    extraPackages = with pkgs.kdePackages; [
      qt5compat
      qtdeclarative
      qtsvg
      qtmultimedia
    ];
  };

  environment.systemPackages = [ mysddm ];
}
