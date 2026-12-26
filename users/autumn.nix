{ inputs, ... }:
{
  my.preset = "full";
  
  programs.git.settings.user = {
    name = "Mark L F Tlau";
    email = "wintersunset95@gmail.com";
  };

  my.email.accounts = {
    wintersunset95 = {
      primary = true;
      address = "wintersunset95@gmail.com";
      realName = "Mark L F Tlau";
    };

    thenicsman = {
      address = "thenicsman@gmail.com";
      realName = "ThenicsMan";
    };

    nauatlau = {
      address = "nauatlau@gmail.com";
      realName = "Naua Tlau";
    };
  };
}
