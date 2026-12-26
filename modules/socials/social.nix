{ config, lib, pkgs, ... }:
let
  chromium = pkgs.chromium;
in
lib.mkIf config.my.features.comms.enable {
  programs.zapfast.enable = true;

  programs.nixcord = {
    enable = true;
    discord.enable = false;
    vesktop.enable = true;

    config = {
      useQuickCss = true;
      plugins = {
        hideMedia.enable = true;
        messageLogger.enable = true;
        typingTweaks.enable = true;
        voiceChatDoubleClick.enable = true;
        webKeybinds.enable = true;
        alwaysTrust.enable = true;
        clearUrls.enable = true;
      };
    };
  };

  xdg.desktopEntries = {
    vesktop = {
      name = "Discord";
      genericName = "Internet Messenger";
      exec = "vesktop --ozone-platform=wayland --enable-gpu-rasterization --enable-zero-copy --ignore-gpu-blocklist --disable-features=Vulkan %U";
      icon = "discord";
      terminal = false;
      type = "Application";
      categories = [ "Network" "InstantMessaging" "Chat" ];
      settings = {
        StartupWMClass = "Vesktop";
        Keywords = "discord;vencord;electron;chat";
        Version = "1.5";
      };
    };
    discordjailed = {
      name = "Discord Jailed";
      genericName = "Internet Messenger";
      exec = "resource-jail -c 150%% -m 2 vesktop --no-sandbox --ozone-platform=wayland --enable-gpu-rasterization --enable-zero-copy --ignore-gpu-blocklist --disable-features=Vulkan %U";
      icon = "discord";
      terminal = false;
      type = "Application";
      categories = [ "Network" "InstantMessaging" "Chat" ];
      settings = {
        StartupWMClass = "Vesktop";
        Keywords = "discord;vencord;electron;chat";
        Version = "1.5";
      };
    };
    instagram-pwa = {
      name = "Instagram";
      comment = "Instagram Web App";
      exec = "${chromium}/bin/chromium --app=https://www.instagram.com --user-data-dir=${config.home.homeDirectory}/.local/share/chromium-instagram";
      icon = "instagram";
      terminal = false;
      type = "Application";
      categories = [ "Network" "InstantMessaging" "Chat" ];
      settings = {
        StartupWMClass = "instagram";
      };
    };
    whatsapp-pwa = {
      name = "WhatsApp";
      comment = "WhatsApp Web App";
      exec = "${chromium}/bin/chromium --app=https://web.whatsapp.com --user-data-dir=${config.home.homeDirectory}/.local/share/chromium-whatsapp";
      icon = "whatsapp";
      terminal = false;
      type = "Application";
      categories = [ "Network" "InstantMessaging" "Chat" ];
      settings = {
        StartupWMClass = "whatsapp";
      };
    };
  };
}

