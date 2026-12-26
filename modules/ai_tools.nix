{ pkgs, config, lib, ... }:
let
  pythonEnv = pkgs.python3.withPackages (ps: with ps; [
    grip
    google-generativeai
    playwright
  ]);
in
lib.mkIf config.my.features.ai.enable {
  home.packages = with pkgs; [
    pythonEnv
    aider-chat
  ];

  programs.antigravity-cli = {
    enable = true;
    enableMcpIntegration = true;
  };

  home.file.".aider.conf.yml".source = config.lib.file.mkOutOfStoreSymlink "${config.my.repoPath}/modules/aider.config.yml";
}
