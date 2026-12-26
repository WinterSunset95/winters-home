{ config, lib, ... }:
lib.mkIf config.my.features.desktop.enable {
  programs.noctalia = {
    enable = true;
  };
  xdg.configFile."noctalia".source = config.lib.file.mkOutOfStoreSymlink "${config.my.repoPath}/modules/noctalia";
}
