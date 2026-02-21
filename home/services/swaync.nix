{ config, pkgs, ... }:

{
  services.swaync.enable = true;
  
  # Copy swaync dotfiles to ~/.config/swaync
  home.file.".config/swaync" = {
    source = ../dotfiles/swaync;
    recursive = true;
  };
}
