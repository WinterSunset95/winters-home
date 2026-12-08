{ config, pkgs, inputs, ... }: 

{
  imports = [
    ../modules/cli-shared.nix     # Pulls in zsh, tmux, nvim, shell tools
    ../modules/browsers.nix
    ../modules/vscode.nix
    ../modules/performance.nix
    ../modules/party.nix
    ../modules/noctalia.nix
    ../modules/discord.nix
    ../modules/theme.nix
    ../modules/kitty.nix
    ../modules/media.nix
    # ../modules/email.nix
    ../modules/qol.nix
    ../modules/minecraft.nix
    # ../modules/auth.nix
    ../modules/ai_tools.nix
    ../modules/hacking.nix
  ];

  nixpkgs.config.allowUnfree = true;

  home.username = "steven";
  home.homeDirectory = "/home/steven";
  
  home.packages = with pkgs; [
    beeper
    spotify
    spotify-player
    playerctl
    openvpn
    networkmanager-openvpn
    stremio-linux-shell
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-ugly
    gst_all_1.gst-libav
  ];

  home.sessionVariables = {
    GST_PLUGIN_SYSTEM_PATH_1_0 = "$HOME/.nix-profile/lib/gstreamer-1.0";
  };

  catppuccin = {
    enable = true;
    autoEnable = true;
    flavor = "mocha";
    accent = "red";
    cursors.enable = true;
  };

  programs.nsticky.enable = true;

  # External Window Manager Configs
  xdg.configFile."niri".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/home-manager/modules/niri";
  xdg.configFile."awesome".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/home-manager/modules/awesome";

  home.stateVersion = "26.05";
}
