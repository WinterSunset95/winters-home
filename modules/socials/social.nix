{ config, pkgs, ... }:
let
  chromium = pkgs.chromium;
in
{
  programs.zapfast = {
    enable = true;
  };

  programs.nixcord = {
    enable = true;
    
    # We use Vesktop instead of the official client for Wayland/Pipewire support
    discord.enable = false;
    vesktop.enable = true;

    config = {
      useQuickCss = true;
      # themeLinks = [
      #   # Matches your Tmux theme
      #   "https://raw.githubusercontent.com/catppuccin/discord/main/themes/mocha.theme.css"
      # ];
      #
      plugins = {
        hideMedia.enable = true;
        messageLogger.enable = true; # Keeps deleted messages visible locally
        typingTweaks.enable = true;
        voiceChatDoubleClick.enable = true;
        webKeybinds.enable = true;
        alwaysTrust.enable = true;
        clearUrls.enable = true; # Strips tracking parameters from links
      };
    };
  };

  xdg.desktopEntries = {
    vesktop = {
      name = "Discord";
      genericName = "Internet Messenger";
      exec = "vesktop --enable-features=UseOzonePlatform --ozone-platform=wayland --enable-gpu-rasterization --enable-zero-copy --ignore-gpu-blocklist --disable-features=Vulkan %U";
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
    "discordjailed" = {
      name = "Discord Jailed";
      genericName = "Internet Messenger";
      # 2GB RAM, 150% CPU
      exec = "resource-jail -c 150%% -m 2 vesktop --no-sandbox --enable-features=UseOzonePlatform --ozone-platform=wayland --enable-gpu-rasterization --enable-zero-copy --ignore-gpu-blocklist --disable-features=Vulkan %U";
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
    "Instagram (PWA)" = {
      name = "Instagram";
      comment = "Instagram Web App";
      exec = "${chromium}/bin/chromium --app=https://www.instagram.com --user-data-dir=${config.home.homeDirectory}/.local/share/chromium-instagram";
      icon = "instagram";
      terminal = false;
      type = "Application";
      categories = [ "Network" "InstantMessaging" "Chat" ];
      # WM_CLASS for proper window grouping (GNOME, etc.)
      settings = {
        StartupWMClass = "instagram";
      };
    };
    "WhatsApp (PWA)" = {
      name = "WhatsApp";
      comment = "WhatsApp Web App";
      exec = "${chromium}/bin/chromium --app=https://web.whatsapp.com --user-data-dir=${config.home.homeDirectory}/.local/share/chrommium-whatsapp";
      icon = "whatsapp";
      terminal = false;
      type = "Application";
      categories = [ "Network" "InstantMessaging" "Chat" ];
      # WM_CLASS for proper window grouping (GNOME, etc.)
      settings = {
        StartupWMClass = "whatsapp";
      };
    };
  };

}
