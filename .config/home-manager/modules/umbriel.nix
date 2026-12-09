{ config, pkgs, lib, ... }:

{
  programs.umbriel = {
    enable = true;

    settings = {
      include = {
        files = [
          "${config.home.homeDirectory}/.config/umbriel/noctalia.toml"
        ];
      };

      general = {
        autostart = [
          "noctalia"
        ];
        mod_key = "Super";
        xwayland = true;
        xwayland_native_resolution = false;
        xwayland_xsettings = true;
        show_cheatsheet = false;
        attach_modal_dialogs = true;
      };

      appearance = {
        prefer_no_csd = true;
        border_width = 2;
        corner_radius = 10;

        blur = {
          enabled = true;
          optimized = true;
          passes = 2;
          radius = 3;
          noise = 0.02;
          brightness = 0.9;
          contrast = 0.9;
          saturation = 1.1;
        };
      };

      animation = {
        enabled = true;
        curve = "easeout";
        duration_ms = 250;

        windows_in = {
          enabled = true;
          curve = "spring:0.65,320";
          style = "popin";
          scale = 0.5;
        };

        windows_out = {
          enabled = true;
          curve = "spring:0.75,800";
          style = "popin";
          scale = 0.8;
        };

        windows_move = {
          enabled = true;
          curve = "spring:0.65,750";
        };

        windows_resize = {
          enabled = true;
          curve = "spring:0.7,850";
        };

        workspaces = {
          enabled = true;
          curve = "spring:0.8,550";
          style = "slide";
        };

        layers = {
          enabled = false;
        };
      };

      input = {
        keyboard = {
          layout = "us,ru";
          options = "grp:caps_toggle,caps:none";
        };
        touchpad = {
          natural_scroll = true;
          scroll_method = "two_finger";
          scroll_factor = 1.0;
        };
        cursor = {
          hide_when_typing = true;
        };
      };

      layout = {
        mode = "scrolling";
        gap = 5;
      };

      keybinds = {
        "Mod+Q" = {
          action = "window-close";
          repeat = false;
        };
        "Mod+Return" = {
          action = "spawn kitty";
          repeat = false;
        };
        "Mod+T" = {
          action = "spawn kitty";
          repeat = false;
        };
        "Mod+Space" = {
          action = "spawn noctalia msg panel-toggle launcher";
          repeat = false;
        };
        "Mod+Z" = {
          action = "workspace-set-layout toggle scrolling stacking";
          repeat = false;
        };
        "Mod+W" = {
          action = "spawn firefox";
          repeat = false;
        };
        "Mod+E" = {
          action = "spawn luciole";
          repeat = false;
        };
        "Mod+X" = {
          action = "spawn Telegram";
          repeat = false;
        };
        "Mod+D" = {
          action = "spawn vesktop";
          repeat = false;
        };
        "Mod+Tab" = {
          action = "overview-toggle";
          repeat = false;
        };
        "Alt+Tab" = "spawn noctalia msg window-switcher hold";
        "Alt+Shift+Tab" = "spawn noctalia msg window-switcher hold reverse";
        "Mod+Shift+F" = "window-toggle-fullscreen";
        "Mod+F" = "window-toggle-maximize";
        "Mod+Shift+T" = {
          action = "window-toggle-floating";
          repeat = false;
        };
        "Mod+R" = "window-cycle-primary-extent";
        "Mod+Comma" = "window-consume-left";
        "Mod+Period" = "window-consume-right";
        "Mod+Shift+W" = {
          action = "column-toggle-tabbed";
          repeat = false;
        };

        "Mod+V" = {
          action = "spawn noctalia msg panel-toggle clipboard";
          repeat = false;
        };
        "Mod+N" = {
          action = "spawn noctalia msg settings-open";
          repeat = false;
        };

        "XF86AudioMute" = {
          action = "spawn noctalia msg volume-mute";
          allow_when_locked = true;
          repeat = false;
        };
        "XF86AudioLowerVolume" = {
          action = "spawn noctalia msg volume-down";
          allow_when_locked = true;
        };
        "XF86AudioRaiseVolume" = {
          action = "spawn noctalia msg volume-up";
          allow_when_locked = true;
        };
        "XF86Display" = {
          action = "dpms-off";
          allow_when_locked = true;
        };
        "XF86MonBrightnessDown" = {
          action = "spawn noctalia msg brightness-down all";
          allow_when_locked = true;
        };
        "XF86MonBrightnessUp" = {
          action = "spawn noctalia msg brightness-up all";
          allow_when_locked = true;
        };
        "XF86AudioMicMute" = {
          action = "spawn noctalia msg mic-mute";
          allow_when_locked = true;
          repeat = false;
        };
        "XF86Search" = {
          action = "spawn noctalia msg media toggle";
          allow_when_locked = true;
          repeat = false;
        };
        "XF86LaunchA" = {
          action = "spawn noctalia msg media previous";
          allow_when_locked = true;
        };
        "XF86Explorer" = {
          action = "spawn noctalia msg media next";
          allow_when_locked = true;
        };
        "Mod+Alt+L" = {
          action = "spawn noctalia msg session lock";
          allow_when_locked = true;
        };
        "Ctrl+Alt+Delete" = {
          action = "spawn noctalia msg panel-toggle session";
          allow_when_locked = true;
        };

        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";
        "Mod+6" = "workspace-switch 6";
        "Mod+7" = "workspace-switch 7";
        "Mod+8" = "workspace-switch 8";
        "Mod+9" = "workspace-switch 9";

        "Mod+Shift+1" = "window-move-to-workspace 1";
        "Mod+Shift+2" = "window-move-to-workspace 2";
        "Mod+Shift+3" = "window-move-to-workspace 3";
        "Mod+Shift+4" = "window-move-to-workspace 4";
        "Mod+Shift+5" = "window-move-to-workspace 5";
        "Mod+Shift+6" = "window-move-to-workspace 6";
        "Mod+Shift+7" = "window-move-to-workspace 7";
        "Mod+Shift+8" = "window-move-to-workspace 8";
        "Mod+Shift+9" = "window-move-to-workspace 9";

        "Mod+H" = "window-focus-left";
        "Mod+J" = "window-focus-down";
        "Mod+K" = "window-focus-up";
        "Mod+L" = "window-focus-right";

        "Mod+Left" = "window-focus-left";
        "Mod+Down" = "window-focus-down";
        "Mod+Up" = "window-focus-up";
        "Mod+Right" = "window-focus-right";

        "Mod+Shift+H" = "column-move-left";
        "Mod+Shift+J" = "window-move-down";
        "Mod+Shift+K" = "window-move-up";
        "Mod+Shift+L" = "column-move-right";

        "Mod+Shift+Left" = "column-move-left";
        "Mod+Shift+Down" = "window-move-down";
        "Mod+Shift+Up" = "window-move-up";
        "Mod+Shift+Right" = "column-move-right";

        "Ctrl+Alt+T" = "spawn noctalia msg panel-toggle wallpaper";
        "Ctrl+Alt+Y" = "spawn noctalia msg panel-toggle noctalia/wallhaven:browser";

        "Print" = {
          action = "spawn noctalia msg screenshot-region";
          repeat = false;
        };
        "Ctrl+Print" = {
          action = "spawn noctalia msg screenshot-fullscreen";
          repeat = false;
        };
        "Alt+Print" = {
          action = "spawn noctalia msg screenshot-window";
          repeat = false;
        };
      };

      window_rule = [
        {
          match = { app_id = "^dev\\.noctalia\\.Noctalia$"; };
          default_floating = true;
          default_floating_size = { width = 0.65; height = 0.75; };
        }
        {
          match = { app_id = [ "^discord$" "^vesktop$" "^firefox$" "^Spotify$" "^libreoffice-writer$" "^MuseScore4$" ]; };
          default_scrolling_extent = 1.0;
        }
        {
          match = { app_id = "^org\\.prismlauncher\\.PrismLauncher$"; };
          default_floating = true;
          default_floating_size = { width = 0.6; height = 0.7; };
        }
        {
          match = { title = "^Подождите… — Prism Launcher"; };
          default_floating = true;
          default_floating_size = { width = 0.35; height = 0.25; };
        }
        {
          match = { title = "^BedrockOnLinux$"; };
          default_floating = true;
          default_floating_size = { width = 0.55; height = 0.65; };
        }
      ];

      layer_rule = [
        {
          match = { namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd)$"; };
          blur = true;
          blur_ignore_alpha = 0.6;
          blur_optimized = false;
        }
      ];
    };
  };
}
