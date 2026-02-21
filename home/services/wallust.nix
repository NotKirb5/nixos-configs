{ config, pkgs, ... }:

{
  home.packages = [ pkgs.wallust ];
  
  # Copy wallust config to ~/.config/wallust
  home.file.".config/wallust" = {
    source = ../dotfiles/wallust;
    recursive = true;
  };
}
