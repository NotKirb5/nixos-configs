{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    
    settings = {
      # Font configuration
      font_family = "FantasqueSansM Nerd Font Mono Bold";
      font_size = 14;
      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";
      
      # Transparency
      background_opacity = "0.9";
      dynamic_background_opacity = true;
      
      # Window
      confirm_os_window_close = 0;
      window_padding_width = 4;
      linux_display_server = "auto";
      
      # Cursor
      cursor_trail = 2;
      cursor = "#dddddd";
      
      # Scrollback
      scrollback_lines = 2000;
      wheel_scroll_min_lines = 1;
      
      # Audio
      enable_audio_bell = false;
      
      # Colors (will be overridden by theme include)
      foreground = "#dddddd";
      background = "#000000";
      selection_foreground = "none";
      selection_background = "none";
    };
    
    # Include your pastel theme
    extraConfig = ''
      include ./kittythemes/pastel.conf
    '';
  };
  
  # Copy kitty themes to ~/.config/kitty
  home.file.".config/kitty/kittythemes" = {
    source = ../dotfiles/kitty/kittythemes;
    recursive = true;
  };
}
