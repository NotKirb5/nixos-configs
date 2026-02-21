{ config, pkgs, ... }:

{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi-wayland;
    terminal = "${pkgs.kitty}/bin/kitty";
  };
  
  # Copy all rofi dotfiles to ~/.config/rofi
  home.file.".config/rofi" = {
    source = ../dotfiles/rofi;
    recursive = true;
  };
}
