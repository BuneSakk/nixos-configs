{ inputs, config, pkgs, ... }:

{
    programs.fish = {
    enable = true;
    interactiveShellInit = ''
        set fish_greeting
        starship init fish | source
        colorscript --random
      '';
    shellAliases = {
      rebuild = "nh os switch";
      sedit = "sudo -E hx";
      edit = "hx";
      update = "nh os switch --update";
      ls="eza -l --color=always --group-directories-first --icons=always"; 
      la="eza -al --color=always --group-directories-first --icons=always";  
      lt="eza -T --color=always --group-directories-first --icons=always"; 
      lta="eza -aT --color=always --group-directories-first --icons=always"; 
    };
  };
}
