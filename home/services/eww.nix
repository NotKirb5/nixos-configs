{ config, pkgs, ... }:

{
  home.packages = [ pkgs.eww ];
  
  # Copy eww dotfiles to ~/.config/eww
  home.file.".config/eww" = {
    source = ../dotfiles/eww;
    recursive = true;
  };
}
