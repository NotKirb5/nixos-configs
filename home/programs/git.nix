{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;
    userName = "NotKirb5";
    userEmail = "lcmang5@gmail.com";
    
    extraConfig = {
      credential."https://github.com" = {
        helper = "";
        helper = "!/run/current-system/sw/bin/gh auth git-credential";
      };
      credential."https://gist.github.com" = {
        helper = "";
        helper = "!/run/current-system/sw/bin/gh auth git-credential";
      };
      filter.lfs = {
        clean = "git-lfs clean -- %f";
        smudge = "git-lfs smudge -- %f";
        process = "git-lfs filter-process";
        required = true;
      };
    };
    
    # Enable delta for better diffs
    delta.enable = true;
  };

  programs.gh = {
    enable = true;
    settings = {
      git_protocol = "https";
    };
  };
}
