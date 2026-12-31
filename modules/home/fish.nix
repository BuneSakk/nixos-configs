{ inputs, config, pkgs, ... }:

{
    programs.fish = {
    enable = true;
    interactiveShellInit = ''
        set fish_greeting
        colorscript --random
        starship init fish | source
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
    plugins = [
        {
            name = "fzf-fish";
            src = inputs.fzf-fish;
        }
    ];
  };
}
