# hosts/droid.nix
{ pkgs, ... }:

{
  imports = [
    ../modules/cli-shared.nix
  ];

  home.stateVersion = "26.05";
}
