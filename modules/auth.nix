{ config, lib, pkgs, ... }:
{
  config = lib.mkMerge [
    # Shared across Desktop and Nix-on-Droid
    {
      programs.gpg.enable = true;
      home.packages = with pkgs; [
        (pass.withExtensions (exts: [ exts.pass-otp ]))
      ];
    }

    # Desktop-only (systemd + Qt/GTK GUI)
    (lib.mkIf (!config.my.isDroid) {
      services.gpg-agent = {
        enable = true;
        pinentry.package = pkgs.pinentry-qt;
      };

      home.packages = with pkgs; [
        pass-secret-service
        polkit_gnome
      ];

      systemd.user.services.polkit-gnome-authentication-agent-1 = {
        Unit = {
          Description = "polkit-gnome-authentication-agent-1";
          Wants = [ "graphical-session.target" ];
          After = [ "graphical-session.target" ];
        };
        Install = {
          WantedBy = [ "graphical-session.target" ];
        };
        Service = {
          Type = "simple";
          ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
          Restart = "on-failure";
          RestartSec = 1;
          TimeoutStopSec = 10;
        };
      };
    })

    # Nix-on-Droid (no systemd, terminal pinentry)
    (lib.mkIf config.my.isDroid {
      home.packages = [ pkgs.pinentry-curses ];

      home.file.".gnupg/gpg-agent.conf".text = ''
        pinentry-program ${pkgs.pinentry-curses}/bin/pinentry-curses
      '';

      programs.zsh.initContent = ''
        export GPG_TTY=$(tty)
      '';
    })
  ];
}

