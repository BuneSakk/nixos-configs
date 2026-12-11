{config, pkgss, inputs, ...}:

{
  programs.git = {
   enable = true;
   settings.user = {
     name  = "BuneSakk";
     email = "arnavsin0511@gmail.com";
    };
  };
}
