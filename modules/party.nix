{ lib, config, ... }:
lib.mkIf config.my.features.rice.enable {
  programs.cava-bg = {
    enable = true;

    # Systemd user service management
    systemd = {
      enable = true;
      # supervisor = true;    # Enable per-output child processes
      memoryMax = "500M";
      # watchdogSec = 30;     # Hardware watchdog (restart on freeze)
    };
  };
  programs.matugen = {
    enable = true;
  };

  xdg.configFile."cava-bg/config.toml".source = config.lib.file.mkOutOfStoreSymlink "${config.my.repoPath}/modules/cava-bg/config.toml";
}
