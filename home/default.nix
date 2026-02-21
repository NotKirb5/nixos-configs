{ config, pkgs, lib, inputs, username, ... }:

{
  imports = [
    ./programs
    ./services
    ./desktop
  ];

  # Home Manager basics
  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "25.05";

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Session variables
  home.sessionVariables = {
    EDITOR = "nvim";
    BROWSER = "firefox";
    TERMINAL = "kitty";
  };

  # Let Home Manager install and manage itself
  programs.home-manager.enable = true;

  # Additional packages not covered by individual modules
  home.packages = with pkgs; [
    # Creative tools
    krita         # Digital painting
    obs-studio    # Streaming/recording
    
    # Media players
    mpv           # Video player
    vlc           # Video player
    haruna        # Qt video player
    
    # File management
    nemo          # File manager
    yazi          # Terminal file manager
    
    # Development
    vscode        # Code editor
    arduino-ide   # Arduino development
    godot         # Game engine
    
    # Browsers
    firefox
    google-chrome
    
    # Communication
    discord
    discord-canary
    zoom-us
    
    # Download tools
    aria2
    spotdl        # Spotify downloader
    
    # Music player (CMUS as alternative to MPD)
    cmus          # Terminal music player
    
    # Archives
    p7zip
    unzip
    
    # Fonts
    fantasque-sans-mono
    nerd-fonts.fantasque-sans-mono
  ];
  
  # XDG user directories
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
