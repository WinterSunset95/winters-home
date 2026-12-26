{ pkgs, config, lib, ... }:
lib.mkIf config.my.features.gaming.enable {
  home.packages = with pkgs; [
    prismlauncher
  ];
}
