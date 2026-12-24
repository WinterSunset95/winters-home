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
    ../modules/qol.nix
    ../modules/minecraft.nix
    ../modules/ai_tools.nix
    ../modules/hacking.nix
  ];

  home.username = "steven";
  home.homeDirectory = "/home/steven";

  my.email.accounts = {};

  home.stateVersion = "26.05";
}
