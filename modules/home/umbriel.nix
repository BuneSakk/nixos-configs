{ inputs, config, pkgs, ... }:

{
    imports = [
     inputs.umbriel.homeModules.default
     inputs.luciole.homeModules.default
   ];

  programs.umbriel = {
    enable = true;
    settings = {
      general.autostart = [ "noctalia" ];
      general.show_cheatsheet = false;
      environment.ELECTRON_OZONE_PLATFORM_HINT = "auto";
      output.eDP-1 = {
        mode = "2880x1800@120.000";
        scale = 1.75;
        hdr = "off";
        workspaces = [ "🐅" "🐄" "💤" "🐑" "🐊" ];
      };
      input = {
        touchpad = {
          natural_scroll = true;
          disable_while_typing = true;
          gestures = {
            three_finger = {
              pinch = "overview_spread";
              pinch_multiplier = 2.0;
            };
            four_finger = {
              pinch = "zoom";
            };
          };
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
       blur = {
         passes = 2;
         radius = 5;
         noise = 0.02;
         client_requests = false;
       };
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
        "Mod+B" = "spawn /home/arnav/AppImages/helium.appimage";
        "Mod+F" = "window-toggle-maximize-to-edges";
        "Mod+Left" = "window-focus-left";
        "Mod+Right" = "window-focus-right";
        "Mod+Up" = "window-focus-up";
        "Mod+Down" = "window-focus-down";
        "Alt+Shift+Left" = "window-move-left";
        "Alt+Shift+Right" = "window-move-right";
        "Alt+Shift+Up" = "window-move-up";
        "Alt+Shift+Down" = "window-move-down";
        "Mod+Shift+1" = "window-move-to-workspace --index 1";
        "Mod+Shift+2" = "window-move-to-workspace --index 2";
        "Mod+Shift+3" = "window-move-to-workspace --index 3";
        "Mod+Shift+4" = "window-move-to-workspace --index 4";
        "Mod+Shift+5" = "window-move-to-workspace --index 5";
        "Mod+1" = "workspace-switch --index 1";
        "Mod+2" = "workspace-switch --index 2";
        "Mod+3" = "workspace-switch --index 3";
        "Mod+4" = "workspace-switch --index 4";
        "Mod+5" = "workspace-switch --index 5";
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
}
