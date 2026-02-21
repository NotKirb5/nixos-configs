{ config, pkgs, ... }:

{
  # MPD (Music Player Daemon)
  services.mpd = {
    enable = true;
    musicDirectory = "/home/boykisser/Music";
    playlistDirectory = "/home/boykisser/.mpd/playlists";
    dbFile = "/home/boykisser/.mpd/mpd.db";
    
    # Use the config file from dotfiles
    extraConfig = builtins.readFile ../dotfiles/mpd/mpd.conf;
  };
  
  # Copy playlists to ~/.mpd/playlists
  home.file.".mpd/playlists" = {
    source = ../dotfiles/mpd/playlists;
    recursive = true;
  };
  
  # RMPC (terminal MPD client)
  home.packages = [ pkgs.rmpc ];
  
  # Copy rmpc configs to ~/.config/rmpc
  home.file.".config/rmpc" = {
    source = ../dotfiles/rmpc;
    recursive = true;
  };
}
