{ pkgs, lib, config, ... }:
lib.mkIf config.my.features.dev.enable {
  programs.vscode = {
    enable = true;
    
    # Automatically update extensions if managed outside Nix (optional)
    # enableExtensionUpdateCheck = false;
    # enableUpdateCheck = false;

    # Install extensions from nixpkgs
    profiles.default = {
      # mutableUserSettings = true;
      extensions = with pkgs.vscode-extensions; [
        bbenoist.nix           # Nix language support
        asvetliakov.vscode-neovim
        dracula-theme.theme-dracula
        svelte.svelte-vscode
        tauri-apps.tauri-vscode
        ms-vsliveshare.vsliveshare
        rust-lang.rust-analyzer
        prettier.prettier-vscode
        bradlc.vscode-tailwindcss
        dbaeumer.vscode-eslint
        christian-kohler.npm-intellisense
        eamodio.gitlens
      ];

      # Declare user settings JSON declaratively
      userSettings = {
        # "workbench.colorTheme" = "Dracula";
        "editor.fontSize" = 14;
        "editor.minimap.enabled" = false;
        "telemetry.telemetryLevel" = "off"; # Disable telemetry
        "update.mode" = "none";
        "extensions.experimental.affinity" = {
          "asvetliakov.vscode-neovim" = 1;
        };
        "npm.packageManager" = "pnpm";
        "vscode-neovim.neovimExecutablePaths.linux" = "${pkgs.neovim}/bin/nvim";
        "vscode-neovim.ctrlKeysForInsertMode" = [];
        "svelte.enable-ts-plugin" = true;
      };

      # Keybindings configuration
      keybindings = [
        {
          key = "ctrl+c";
          command = "editor.action.clipboardCopyAction";
          when = "editorTextFocus";
        }
        {
          key = "j j";
          command = "vscode-neovim.escape";
          when = "editorTextFocus && neovim.mode == insert";
        }
      ];
    };
  };
}
