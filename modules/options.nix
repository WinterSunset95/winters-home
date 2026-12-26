{ config, lib, ... }:
let
  preset = config.my.preset;
in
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
      default = "${config.home.homeDirectory}/nixos-config";
      description = "Path to the NixOS system flake used by update-sys.";
    };

    preset = lib.mkOption {
      type = lib.types.enum [ "cli" "desktop" "full" ];
      default = "cli";
      description = "High-level feature bundle; individual my.features.* flags override this.";
    };

    features = {
      desktop.enable = lib.mkEnableOption "Core GUI desktop stack (browsers, kitty, noctalia, theme, media, qol, performance)";
      comms.enable   = lib.mkEnableOption "Messaging & social apps (Vesktop/nixcord, ZapFast, web apps)";
      rice.enable    = lib.mkEnableOption "Visual extras (cava-bg)";
      dev.enable     = lib.mkEnableOption "Heavy development toolchain (VS Code, compilers, LSPs)";
      gaming.enable  = lib.mkEnableOption "Gaming stack (Minecraft / Prism Launcher)";
      hacking.enable = lib.mkEnableOption "Security & CTF tooling";
      ai.enable      = lib.mkEnableOption "AI CLI & helper tools";
    };
  };

  config.my.features = {
    desktop.enable = lib.mkDefault (preset != "cli");
    comms.enable   = lib.mkDefault (preset != "cli");
    rice.enable    = lib.mkDefault (preset != "cli");

    dev.enable     = lib.mkDefault (preset == "full");
    gaming.enable  = lib.mkDefault (preset == "full");
    hacking.enable = lib.mkDefault (preset == "full");
    ai.enable      = lib.mkDefault (preset == "full");
  };
}

