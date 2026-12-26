{ pkgs, config, lib, ... }: {
  home.packages =
    (with pkgs; [
      neovim
      tree-sitter
      ripgrep
      fd
      gnumake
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
    ])
    ++ lib.optionals (!config.my.isDroid) (with pkgs; [
      # Will be installed only on desktops
      wl-clipboard
    ]);

  home.shellAliases = {
    vi = "nvim";
    vim = "nvim";
  };

  home.sessionVariables = {
    EDITOR = "nvim";
  } // lib.optionalAttrs (!config.my.isDroid) {
    NIX_SVELTE_PLUGIN_PATH = "${pkgs.svelte-language-server}/lib/node_modules/svelte-language-server/node_modules/typescript-svelte-plugin";
  };

  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.my.repoPath}/modules/nvim";
}
