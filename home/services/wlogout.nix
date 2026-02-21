{ config, pkgs, ... }:

{
  home.packages = [ pkgs.wlogout ];
  
  # Copy wlogout dotfiles to ~/.config/wlogout
  home.file.".config/wlogout" = {
    source = ../dotfiles/wlogout;
    recursive = true;
  };
}
