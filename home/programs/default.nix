{ config, pkgs, ... }:

{
  imports = [
    ./git.nix
    ./zsh.nix
    ./kitty.nix
    ./nvim.nix
    ./fastfetch.nix
  ];
}
