{ inputs, config, pkgs, ... }:

 {

   imports = [
     inputs.umbriel.homeModules.default
     inputs.luciole.homeModules.default
   ];

   home.username = "arnav";
   home.homeDirectory = "/home/arnav";
   home.stateVersion = "26.05";


  programs.ghostty = {
   enable = true;
   settings = {
     font-family = "Maple Mono NF";
     font-size = 12;
     command = "fish";
     theme = "~/.config/ghostty/themes/noctalia";
   };
  };

  programs.git = {
   enable = true;
   settings.user = {
     name  = "BuneSakk";
     email = "arnavsin0511@gmail.com";
    };
  };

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

  programs.umbriel = {
    enable = true;
    settings = {
      general.autostart = [ "noctalia" ];
      output.eDP-1 = {
        mode = "2880x1800@120.000";
        scale = 1.75;
        hdr = "auto";
        workspaces = [ "🐅" "🐄" "💤" "🐑" "🐊" ];
      };
      input = {
        touchpad = {
          natural_scroll = true;
          disable_while_typing = true;
        };
        cursor = {
          theme = "ComixCursors-White";
          size = 40;
          follows_focus = true;
          hide_when_typing = true;
          hide_timeout_ms = 3000;
        };
        focus = {
          follows_mouse = "sloppy";
          follows_mouse_max_scroll = 0;
        };
      };
 
     include.optional = {
       files = [
        "~/.config/umbriel/noctalia.toml"
       ];
     };
     
     appearance = {
       border_width = 0;
       outer_border_width = 0;
       prefer_no_csd = true;
       corner_radius = 15;
     };


     layer_rule = [
       {
        match.namespace = ''^noctalia-(bar-[^"]+|notification|dock|panel|attached-panel|osd)$'';
        blur = true;
        blur_ignore_alpha = 0.2;
        blur_optimized = false;
     }
   ];

       window_rule = [

       {
        blur = true;
        blur_optimized = false;
       }


       {
        match.is_alone = true;
        match.is_only_window = true;
        default_maximize = true;
       }


     {
       match.app_id = "^dev.noctalia.Noctalia$";
       default_floating = true;
     }

     {
      match.app_id = "^dev.noctalia.luciole$";
      default_floating = true;
     }

     {
       match.app_id = "firefox";
       default_maximize = true;
     }

   ];

      layout = {
          gap = 5;
      };

      keybinds = {
        "Mod+Return" = "spawn ghostty";
        "Mod+Q" = "window-close";
        "Mod+Space" = "spawn noctalia msg panel-toggle launcher";
        "Mod+V" = "spawn noctalia msg panel-toggle clipboard";
        "Mod+W" = "spawn noctalia msg panel-toggle wallpaper";
        "Mod+Shift+S" = "spawn noctalia msg screenshot-region";
        "Print" = "spawn noctalia msg screenshot-fullscreen";
        "Mod+L" = "spawn noctalia msg session lock ";
        "Mod+I" = "spawn noctalia msg settings-toggle";
        "Mod+E" = "spawn luciole";
        "Mod+B" = "spawn firefox";
        "Mod+F" = "window-toggle-maximize-to-edges";
        "Mod+Left" = "window-focus-left";
        "Mod+Right" = "window-focus-right";
        "Mod+Up" = "window-focus-up";
        "Mod+Down" = "window-focus-down";
        "Alt+Shift+Left" = "window-move-left";
        "Alt+Shift+Right" = "window-move-right";
        "Alt+Shift+Up" = "window-move-up";
        "Alt+Shift+Down" = "window-move-down";
        "Mod+Shift+1" = "window-move-to-workspace 1";
        "Mod+Shift+2" = "window-move-to-workspace 2";
        "Mod+Shift+3" = "window-move-to-workspace 3";
        "Mod+Shift+4" = "window-move-to-workspace 4";
        "Mod+Shift+5" = "window-move-to-workspace 5";
        "Mod+Shift+6" = "window-move-to-workspace 6";
        "Mod+Shift+7" = "window-move-to-workspace 7";
        "Mod+Shift+8" = "window-move-to-workspace 8";
        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";
        "Mod+6" = "workspace-switch 6";
        "Mod+7" = "workspace-switch 7";
        "Mod+8" = "workspace-switch 8";
        "Mod+T" = "window-toggle-floating";
        "Mod+Alt+Space" = "scratchpad-toggle";
        "Mod+Shift+Space" = "window-toggle-scratchpad";
        "Alt+Tab" = "spawn noctalia msg window-switcher";
        "Mod+Comma" = "spawn noctalia msg panel-toggle control-center";
        "Mod+Period" = "spawn noctalia msg panel-toggle launcher '/emo '";
        "Mod+Escape" = "spawn noctalia msg panel-toggle session";
        "Mod+P" = "spawn noctalia msg panel-toggle noctalia/umbriel-companion:panel";
        "Mod+A" = "spawn noctalia msg caffeine-toggle";
        "XF86AudioRaiseVolume" = { action = "spawn noctalia msg volume-up"; allow_when_locked = true; };
        "XF86AudioLowerVolume" = { action = "spawn noctalia msg volume-down"; allow_when_locked = true; };
        "XF86AudioMute" = { action = "spawn noctalia msg volume-mute"; allow_when_locked = true; repeat = false; };
        "Mod+Shift+XF86TouchpadOff" = { action = "spawn noctalia msg media toggle"; allow_when_locked = true; repeat = false; };
        "Mod+Shift+Right" = { action = "spawn noctalia msg media next"; allow_when_locked = true; };
        "Mod+Shift+Left" = { action = "spawn noctalia msg media previous"; allow_when_locked = true; };
        "XF86MonBrightnessUp" = { action = "spawn noctalia msg brightness-up"; allow_when_locked = true; };
        "XF86MonBrightnessDown" = { action = "spawn noctalia msg brightness-down"; allow_when_locked = true; };
      };
    };
  };



  home.packages = with pkgs; [
    helix
    btop
    dwt1-shell-color-scripts
    vscode
    starship
    devenv
    discord
    bat
    nixd
    eza
    nil 
    papers
    showtime
    loupe
  ];

 }
