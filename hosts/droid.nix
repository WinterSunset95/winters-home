{ pkgs, ... }:
{
  imports = [
    ../modules/cli-shared.nix
  ];

  my.isDroid = true;

  home.packages = with pkgs; [
    gnupg
    pinentry-curses
    (pass.withExtensions (exts: [ exts.pass-otp ]))
  ];

  home.file.".gnupg/gpg-agent.conf".text = ''
    pinentry-program ${pkgs.pinentry-curses}/bin/pinentry-curses
  '';

  programs.zsh.initContent = ''
    export GPG_TTY=$(tty)
  '';

  home.stateVersion = "24.05";
}

