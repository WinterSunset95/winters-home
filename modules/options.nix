{ config, lib, ... }:
{
  options.my = {
    isDroid = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "True when running under nix-on-droid (no systemd, no NixOS).";
    };

    repoPath = lib.mkOption {
      type = lib.types.str;
      default = "${config.home.homeDirectory}/.config/home-manager";
      description = "Local checkout path for out-of-store symlinks and switch aliases.";
    };

    nixosRepoPath = lib.mkOption {
      type = lib.types.str;
      default = "/etc/nixos";
      description = "Path to the NixOS system flake used by update-sys.";
    };
  };
}

