{inputs, ...}: {
  imports = [
    inputs.pollen.homeModules.default
  ];

  programs.umbriel = {
    enable = true;
    settings = {
      general.show_cheatsheet = false;
      environment.ELECTRON_OZONE_PLATFORM_HINT = "auto";
      output.eDP-1 = {
        mode = "2880x1800@120.000";
        scale = 1.75;
        hdr = "off";
        workspaces = ["🐅" "🐄" "💤" "🐑" "🐊"];
      };
      input = {
        touchpad = {
          natural_scroll = true;
          disable_while_typing = true;
          gestures = {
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
          match.app_id = "^dev.noctalia.luciole$";
          default_floating = true;
        }
      ];

      layout = {
        gap = 5;
      };

      keybinds = {
        "Mod+Return" = "spawn ghostty";
        "Mod+Q" = "window-close";
        "Mod+Space" = "spawn pollen-msg panel-toggle launcher";
        "Mod+V" = "spawn pollen-msg panel-toggle clipboard";
        "Mod+W" = "spawn pollen-msg panel-toggle wallpaper";
        "Mod+Shift+S" = "spawn pollen-msg screenshot-region";
        "Print" = "spawn pollen-msg screenshot-fullscreen";
        "Mod+L" = "spawn pollen-msg session lock ";
        "Mod+I" = "spawn pollen-msg settings-toggle";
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
        "Alt+Tab" = "spawn pollen-msg window-switcher";
        "Mod+Comma" = "spawn pollen-msg panel-toggle control-center";
        "Mod+Period" = "spawn pollen-msg panel-toggle launcher '/emo '";
        "Mod+Escape" = "spawn pollen-msg panel-toggle session";
        "Mod+P" = "spawn pollen-msg panel-toggle noctalia/umbriel-companion:panel";
        "Mod+A" = "spawn pollen-msg caffeine-toggle";
        "XF86AudioRaiseVolume" = {
          action = "spawn pollen-msg volume-up";
          allow_when_locked = true;
        };
        "XF86AudioLowerVolume" = {
          action = "spawn pollen-msg volume-down";
          allow_when_locked = true;
        };
        "XF86AudioMute" = {
          action = "spawn pollen-msg volume-mute-toggle";
          allow_when_locked = true;
          repeat = false;
        };
        "Mod+Shift+XF86TouchpadOff" = {
          action = "spawn pollen-msg media-toggle";
          allow_when_locked = true;
          repeat = false;
        };
        "Mod+Shift+Right" = {
          action = "spawn pollen-msg media-next";
          allow_when_locked = true;
        };
        "Mod+Shift+Left" = {
          action = "spawn pollen-msg media-previous";
          allow_when_locked = true;
        };
        "XF86MonBrightnessUp" = {
          action = "spawn pollen-msg brightness-up";
          allow_when_locked = true;
        };
        "XF86MonBrightnessDown" = {
          action = "spawn pollen-msg brightness-down";
          allow_when_locked = true;
        };
      };
    };
  };
}
