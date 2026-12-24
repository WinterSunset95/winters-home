{
  imports = [
    ../modules/cli-shared.nix
    ../modules/browsers.nix
    ../modules/vscode.nix
    ../modules/performance.nix
    ../modules/party.nix
    ../modules/noctalia.nix
    ../modules/discord.nix
    ../modules/theme.nix
    ../modules/kitty.nix
    ../modules/media.nix
    ../modules/qol.nix
    ../modules/minecraft.nix
    ../modules/ai_tools.nix
    ../modules/hacking.nix
    ../modules/email.nix
  ];

  home.username = "autumn";
  home.homeDirectory = "/home/autumn";

  my.email.accounts = {
    wintersunset95 = {
      primary = true;
      address = "wintersunset95@gmail.com";
      realName = "Mark L F Tlau";
    };

    redacted = {
      address = "redacted@gmail.com";
      realName = "Redacted User";
    };

    thenicsman = {
      address = "thenicsman@gmail.com";
      realName = "ThenicsMan";
    };

    nauatlau = {
      address = "nauatlau@gmail.com";
      realName = "Naua Tlau";
    };

    redacted = {
      address = "redacted@gmail.com";
      realName = "Redacted User";
    };

    redacted = {
      address = "redacted@gmail.com";
      realName = "Redacted User";
    };

    redacted = {
      address = "redacted@gmail.com";
      realName = "Redacted User";
    };

    redacted = {
      address = "redacted@gmail.com";
      realName = "Redacted User";
    };
  };

  home.stateVersion = "26.05";
}
