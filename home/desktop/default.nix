{ config, pkgs, ... }:

{
  imports = [
    ./hyprland.nix
    ./rofi.nix
    ./gtk.nix
  ];
  
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    documents = "$HOME/Documents";
    download = "$HOME/Downloads";
    music = "$HOME/Music";
    pictures = "$HOME/Pictures";
    videos = "$HOME/Videos";
  };
}
