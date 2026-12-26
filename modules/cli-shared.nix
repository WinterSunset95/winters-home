{ config, pkgs, ... }:

{
  imports = [
    ./options.nix
    ./zsh.nix
    ./tmux.nix
    ./shell_tools.nix
    ./neovim.nix
    ./auth.nix
    ./email.nix
    ./git.nix
  ];

  programs.home-manager.enable = true;

  programs.git.enable = true;

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };
}

