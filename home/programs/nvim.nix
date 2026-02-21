{ config, pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    
    # Dependencies for LazyVim
    extraPackages = with pkgs; [
      lua-language-server
      stylua
      ripgrep
      fd
      fzf
      nodejs
      git
    ];
  };
  
  # Copy nvim dotfiles to ~/.config/nvim
  home.file.".config/nvim" = {
    source = ../dotfiles/nvim;
    recursive = true;
  };
}
