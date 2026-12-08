{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "WinterSunset95";
        email = "wintersunset95@gmail.com";
      };
    };
    ignores = [ ".direnv/" ".env" ".envrc" "result" ".DS_STORE" ];
  };
}
