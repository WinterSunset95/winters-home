# hosts/droid.nix
{ pkgs, ... }:

{
  imports = [
    ../modules/cli-shared.nix
  ];

  nixpkgs.config.allowUnfree = true;

  home.username = "nix-on-droid";
  home.homeDirectory = "/data/data/com.termux.nix/files/home";
  home.stateVersion = "26.05";
}
