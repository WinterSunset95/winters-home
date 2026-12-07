# hosts/droid.nix
{ pkgs, ... }:

{
  imports = [
    ../modules/cli-shared.nix
  ];

  home.stateVersion = "24.05";
}
