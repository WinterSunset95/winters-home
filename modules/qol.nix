{ config, lib, pkgs, ... }:
lib.mkIf config.my.features.desktop.enable {
  home.packages = with pkgs; [
    nemo-with-extensions
    nemo-fileroller

    # proton-vpn
    # proton-vpn-cli

    wireguard-tools

    obs-studio

    openvpn
    networkmanager-openvpn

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

  programs.zathura = {
    enable = true;
  };
}
