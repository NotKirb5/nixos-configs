{ config, pkgs, ... }:

{
  home.packages = [ pkgs.cava ];
  
  # Copy cava config to ~/.config/cava
  home.file.".config/cava" = {
    source = ../dotfiles/cava;
    recursive = true;
  };
}
