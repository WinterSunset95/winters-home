{ pkgs, config, lib, ... }: {
  home.packages =
    (with pkgs; [
      neovim
      tree-sitter
      ripgrep
      fd
      gnumake
    ])
    ++ lib.optionals (!config.my.isDroid && config.my.features.desktop.enable) [
      pkgs.wl-clipboard
    ]
    ++ lib.optionals config.my.features.dev.enable (with pkgs; [
      gcc
      cargo
      svelte-language-server
      lua-language-server
      nil
      nixpkgs-fmt
      pyright
      vtsls
      prettier
      gopls
    ]);

  home.shellAliases = {
    vi = "nvim";
    vim = "nvim";
  };

  home.sessionVariables = {
    EDITOR = "nvim";
  } // lib.optionalAttrs config.my.features.dev.enable {
    NIX_SVELTE_PLUGIN_PATH = "${pkgs.svelte-language-server}/lib/node_modules/svelte-language-server/node_modules/typescript-svelte-plugin";
  };

  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.my.repoPath}/modules/nvim";
}
