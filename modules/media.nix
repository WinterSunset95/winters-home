{ config, lib, pkgs, ... }:
lib.mkIf config.my.features.desktop.enable {
  programs.feh = {
    enable = true;
  };
  programs.mpv = {
    enable = true;
  };
  programs.imv = {
    enable = true;
  };
  home.packages = with pkgs; [
    vlc
    grayjay
    freetube
    spotify
    spotify-player
    playerctl
    stremio-linux-shell

    beeper
  ];
}
