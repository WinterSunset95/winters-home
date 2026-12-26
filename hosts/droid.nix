{ pkgs, ... }:
{
  imports = [
    ../modules/cli-shared.nix
  ];

  my.isDroid = true;

  # Make TERM=xterm-kitty work over plain SSH (for Zsh, tmux, and Neovim)
  home.file.".terminfo/x/xterm-kitty".source =
    "${pkgs.kitty.terminfo}/share/terminfo/x/xterm-kitty";

  # Ensure UTF-8 renders over sshd without needing glibcLocales
  home.sessionVariables = {
    LANG = "C.UTF-8";
  };

  home.stateVersion = "24.05";
}
