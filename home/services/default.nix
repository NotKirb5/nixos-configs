{ config, pkgs, ... }:

{
  imports = [
    ./swaync.nix
    ./eww.nix
    ./cava.nix
    ./wallust.nix
    ./mpd.nix
    ./wlogout.nix
  ];
}
