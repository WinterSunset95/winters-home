{ pkgs, config, ... }: {
  programs.noctalia = {
    enable = true;
  };
  xdg.configFile."noctalia".source = config.lib.file.mkOutOfStoreSymlink "${config.my.repoPath}/modules/noctalia";
}
