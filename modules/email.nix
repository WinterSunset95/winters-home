{ config, lib, pkgs, ... }:
let
  cfg = config.my.email;
in
{
  options.my.email.accounts = lib.mkOption {
    type = lib.types.attrsOf (
      lib.types.submodule ({ name, ... }: {
        options = {
          primary = lib.mkOption {
            type = lib.types.bool;
            default = false;
          };
          address = lib.mkOption {
            type = lib.types.str;
          };
          userName = lib.mkOption {
            type = lib.types.nullOr lib.types.str;
            default = null;
          };
          realName = lib.mkOption {
            type = lib.types.str;
          };
          passPath = lib.mkOption {
            type = lib.types.str;
            default = "Email/${name}";
          };
          imapHost = lib.mkOption {
            type = lib.types.str;
            default = "imap.gmail.com";
          };
          smtpHost = lib.mkOption {
            type = lib.types.str;
            default = "smtp.gmail.com";
          };
        };
      })
    );
    default = { };
  };

  config = lib.mkIf (cfg.accounts != { }) {
    programs.neomutt.enable = true;
    programs.mbsync.enable = true;
    programs.msmtp.enable = true;

    services.imapnotify = {
      enable = true;
      path = [ pkgs.pass pkgs.gnupg ];
    };

    accounts.email.accounts = lib.mapAttrs (name: acc: {
      inherit (acc) primary address realName;
      userName = if acc.userName != null then acc.userName else acc.address;
      passwordCommand = "pass ${acc.passPath}";

      imap.host = acc.imapHost;
      smtp.host = acc.smtpHost;

      mbsync = {
        enable = true;
        create = "both";
        expunge = "both";
      };

      msmtp.enable = true;
      neomutt.enable = true;

      imapnotify = {
        enable = true;
        boxes = [ "Inbox" ];
        onNotify = "${pkgs.isync}/bin/mbsync ${name}";
        onNotifyPost = "${pkgs.libnotify}/bin/notify-send 'New Email: ${acc.address}' 'Check Neomutt.'";
      };
    }) cfg.accounts;
  };
}
