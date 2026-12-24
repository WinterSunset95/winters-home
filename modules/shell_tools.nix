{ pkgs, config, ... }: {
  home.packages = with pkgs; [
    ncdu
    tldr
    unzip
    btop
  ];

  programs.yazi = {
    enable = true;
    enableBashIntegration = true;
    enableZshIntegration = true;
  };

  programs.zoxide = {
    enable = true;

    enableBashIntegration = true;
    enableZshIntegration = true;
  };

  programs.gh = {
    enable = true;
    settings = {
      git_protocol = "ssh";
    };
    extensions = [
      pkgs.gh-dash
    ];
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        AddKeysToAgent = "yes";
        ServerAliveInterval = 60;
      };
      # "my-server" = {
      #   hostname = "192.168.1.50";
      #   user = "alice";
      #   port = 2222;
      #   identityFile = "~/.ssh/id_ed25519";
      # };
    };
  };

  services.wayvnc = {
    enable = true;
    settings = {
      address = "0.0.0.0";
      port = 5900;
    };
  };
}
