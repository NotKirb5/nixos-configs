{ config, pkgs, ... }:

{
  home.packages = [ pkgs.fastfetch ];
  
  # Copy fastfetch config to ~/.config/fastfetch
  home.file.".config/fastfetch" = {
    source = ../dotfiles/fastfetch;
    recursive = true;
  };
}
