{ pkgs, config, lib, ... }:
lib.mkIf config.my.features.hacking.enable {
  home.packages = with pkgs; [
    nmap
    burpsuite
    zap
  ];
}
