{ config, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    
    oh-my-zsh = {
      enable = true;
      theme = "comfyline";
      customPkgs = [
        # Custom themes copied from dotfiles
      ];
      plugins = [ "git" "zsh-autosuggestions" "zsh-syntax-highlighting" ];
    };
    
    # Copy custom zsh themes
    initExtraFirst = ''
      # Copy comfyline theme to oh-my-zsh custom themes
      mkdir -p ~/.oh-my-zsh/custom/themes
      cp ${../dotfiles/zsh}/*.zsh-theme ~/.oh-my-zsh/custom/themes/ 2>/dev/null || true
    '';
    
    initExtra = ''
      # Run fastfetch on startup
      fastfetch
    '';
    
    shellAliases = {
      # Common aliases
      ll = "ls -la";
      la = "ls -a";
      l = "ls -CF";
      
      # Git aliases
      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gp = "git push";
      gl = "git pull";
      
      # Nix aliases
      nix-switch = "sudo nixos-rebuild switch --flake ~/nix-configs#osage-nixos";
      nix-update = "sudo nixos-rebuild switch --flake ~/nix-configs#osage-nixos --upgrade";
      home-switch = "home-manager switch --flake ~/nix-configs";
      
      # Editor
      v = "nvim";
      vi = "nvim";
      vim = "nvim";
    };
    
    history = {
      size = 10000;
      save = 10000;
      ignoreDups = true;
      ignoreSpace = true;
    };
  };
  
  # Set ZSH environment variable
  home.sessionVariables = {
    ZSH = "${pkgs.oh-my-zsh}/share/oh-my-zsh";
  };
}
