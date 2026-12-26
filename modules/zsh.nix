{ config, lib, pkgs, ... }: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    history = {
      size = 100000;
      save = 100000;
      ignoreDups = true;
      share = true;
    };

    shellAliases = {
      ll = "ls -la";
      update-home =
        if config.my.isDroid then
          "nix-on-droid switch --flake ${config.my.repoPath}"
        else
          "home-manager switch --flake ${config.my.repoPath}#${config.home.username}";
    } // lib.optionalAttrs (!config.my.isDroid) {
      update-sys = "sudo nixos-rebuild switch --flake ${config.my.nixosRepoPath}";
    };

    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "docker"
        "sudo"
      ];
      theme = "robbyrussell";
    };
  };
}
