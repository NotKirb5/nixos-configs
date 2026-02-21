{ config, pkgs, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;
    systemd.enable = true;
    
    # Additional packages needed by your scripts
    extraConfig = ''
      # Source your configs from the Nix store
      source = ~/.config/hypr/monitors.conf
      source = ~/.config/hypr/UserConfigs/Laptops.conf
      source = ~/.config/hypr/UserConfigs/UserAnimations.conf
      
      # Set programs
      $terminal = kitty
      $fileManager = nemo
      $menu = rofi -show drun
      $browser = firefox
      $eww = eww
      
      # Autostart
      exec-once = systemctl --user start hyprpolkitagent
      exec-once = cava
      exec-once = $HOME/.config/hypr/scripts/WaybarCava.sh
      exec-once = hypridle
      exec-once = swww-daemon --format xrgb &
      exec-once = $eww daemon & $eww open main
      exec-once = swaync-client -swb
      
      # Basic keybindings
      bind = SUPER, Return, exec, $terminal
      bind = SUPER, Q, killactive
      bind = SUPER, M, exit
      bind = SUPER, E, exec, $fileManager
      bind = SUPER, V, togglefloating
      bind = SUPER, R, exec, $menu
      bind = SUPER, P, pseudo
      bind = SUPER, J, togglesplit
      bind = SUPER, F, fullscreen
      
      # Move focus
      bind = SUPER, left, movefocus, l
      bind = SUPER, right, movefocus, r
      bind = SUPER, up, movefocus, u
      bind = SUPER, down, movefocus, d
      
      # Switch workspaces
      bind = SUPER, 1, workspace, 1
      bind = SUPER, 2, workspace, 2
      bind = SUPER, 3, workspace, 3
      bind = SUPER, 4, workspace, 4
      bind = SUPER, 5, workspace, 5
      bind = SUPER, 6, workspace, 6
      bind = SUPER, 7, workspace, 7
      bind = SUPER, 8, workspace, 8
      bind = SUPER, 9, workspace, 9
      bind = SUPER, 0, workspace, 10
      
      # Move to workspace
      bind = SUPER SHIFT, 1, movetoworkspace, 1
      bind = SUPER SHIFT, 2, movetoworkspace, 2
      bind = SUPER SHIFT, 3, movetoworkspace, 3
      bind = SUPER SHIFT, 4, movetoworkspace, 4
      bind = SUPER SHIFT, 5, movetoworkspace, 5
      bind = SUPER SHIFT, 6, movetoworkspace, 6
      bind = SUPER SHIFT, 7, movetoworkspace, 7
      bind = SUPER SHIFT, 8, movetoworkspace, 8
      bind = SUPER SHIFT, 9, movetoworkspace, 9
      bind = SUPER SHIFT, 0, movetoworkspace, 10
      
      # Mouse bindings
      bindm = SUPER, mouse:272, movewindow
      bindm = SUPER, mouse:273, resizewindow
      
      # General settings
      general {
        gaps_in = 5
        gaps_out = 10
        border_size = 2
        col.active_border = rgba(33ccffee) rgba(00ff99ee) 45deg
        col.inactive_border = rgba(595959aa)
        layout = dwindle
        allow_tearing = false
      }
      
      # Decoration
      decoration {
        rounding = 10
        blur {
          enabled = true
          size = 3
          passes = 1
        }
        shadow {
          enabled = true
          range = 4
          render_power = 3
          color = rgba(1a1a1aee)
        }
      }
      
      # Animations
      animations {
        enabled = true
        bezier = myBezier, 0.05, 0.9, 0.1, 1.05
        animation = windows, 1, 7, myBezier
        animation = windowsOut, 1, 7, default, popin 80%
        animation = border, 1, 10, default
        animation = borderangle, 1, 8, default
        animation = fade, 1, 7, default
        animation = workspaces, 1, 6, default
      }
      
      # Layout
      dwindle {
        pseudotile = true
        preserve_split = true
      }
      
      # Input
      input {
        kb_layout = us
        follow_mouse = 1
        touchpad {
          natural_scroll = true
        }
        sensitivity = 0
      }
      
      # Gestures
      gestures {
        workspace_swipe = true
      }
      
      # Misc
      misc {
        force_default_wallpaper = 0
      }
    '';
  };
  
  # Copy all hyprland dotfiles to ~/.config/hypr
  home.file.".config/hypr" = {
    source = ../dotfiles/hypr;
    recursive = true;
  };
  
  # Hypridle for idle management
  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "hyprlock";
        before_sleep_cmd = "hyprlock";
        after_sleep_cmd = "hyprctl dispatch dpms on";
      };
      listener = [
        {
          timeout = 300;
          on-timeout = "hyprlock";
        }
        {
          timeout = 600;
          on-timeout = "hyprctl dispatch dpms off";
          on-resume = "hyprctl dispatch dpms on";
        }
      ];
    };
  };
  
  # Hyprlock for screen locking
  programs.hyprlock = {
    enable = true;
    settings = {
      general = {
        disable_loading_bar = true;
        grace = 5;
      };
      background = [
        {
          path = "screenshot";
          blur_passes = 3;
          blur_size = 8;
        }
      ];
      input-field = [
        {
          size = "200, 50";
          position = "0, -80";
          monitor = "";
          dots_center = true;
          fade_on_empty = false;
          font_color = "rgb(202, 211, 245)";
          inner_color = "rgb(91, 96, 120)";
          outer_color = "rgb(24, 25, 38)";
          outline_thickness = 5;
          placeholder_text = ''<span foreground="##cad3f5">Password...</span>'';
          shadow_passes = 2;
        }
      ];
    };
  };
  
  # Additional packages that hyprland scripts might need
  home.packages = with pkgs; [
    swww           # Wallpaper daemon
    grimblast      # Screenshot tool
    wl-clipboard   # Clipboard utilities
    wallust        # Color scheme generator (used by your configs)
    libnotify      # notify-send
  ];
}
