{
  inputs,
  pkgs,
  ...
}:

{
  imports = [
    inputs.noctalia.homeModules.default
    inputs.luciole.homeModules.default
    inputs.umbriel.homeModules.default
  ];

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true; # Untuk aplikasi XWayland
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;
  };

  gtk = {
    enable = true;
    iconTheme = {
      package = pkgs.papirus-icon-theme;
      name = "Papirus-Dark";
    };
  };

  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        view_mode = "grid";
        show_hidden = false;
      };
    };
  };

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = {
      accessibility = {
        ui_scale = 1.20;
      };

      bar.default = {
        concave_edge_corners = false;
        center = [ "clock" ];
        end = [
          "sysmon_2"
          "sysmon_3"
          "separator"
          "group:g3"
          "separator-1"
          "group:g2"
          "separator"
          "session"
        ];
        start = [
          "workspaces"
          "separator"
          "tray"
        ];
        margin_edge = 0;
        margin_ends = 0;
        # radius_bottom_right = 10;
        # radius_bottom_left = 10;
        radius = 0;
        scale = 1.20;
        thickness = 40;
        font_family = "CaskaydiaCove Nerd Font";
        font_weight = 800;
        background_opacity = 0.5;
        padding = 15;
        border_width = 0;
        position = "bottom";
        layer = "top";
        capsule_radius = 0;

        capsule_group = [
          {
            id = "g2";
            members = [
              "notifications"
              "network"
              "volume"
            ];
            widget_spacing = 10;
            opacity = 0;
          }
          {
            id = "g3";
            members = [
              "settings"
              "nightlight"
              "control-center"
            ];
            widget_spacing = 5;
            opacity = 0;
          }
        ];
      };

      shell = {
        clipboard_image_action_command = "satty -f -";
        launch_apps_as_systemd_services = true;
        polkit_agent = true;
        settings_show_advanced = true;

        greeter_sync = {
          auto_sync = true;
        };

        panel = {
          open_near_click_control_center = true;
          session_placement = "floating";
          session_position = "center";
          transparency_mode = "glass";
        };

        screenshot = {
          copy_to_clipboard = true;
          pipe_command = "satty -f -";
          pipe_to_command = true;
          save_to_file = false;
        };

        session.actions = [
          {
            action = "lock";
            countdown_seconds = 0.0;
            enabled = true;
            shortcut = "1";
            variant = "default";
          }
          {
            action = "logout";
            countdown_seconds = 0.0;
            enabled = true;
            shortcut = "2";
            variant = "default";
          }
          {
            action = "lock_and_suspend";
            countdown_seconds = 3.0;
            enabled = true;
            shortcut = "3";
            variant = "default";
          }
          {
            action = "reboot";
            countdown_seconds = 3.0;
            enabled = true;
            shortcut = "4";
            variant = "default";
          }
          {
            action = "shutdown";
            countdown_seconds = 3.0;
            enabled = true;
            shortcut = "5";
            variant = "destructive";
          }
        ];

        screen_corners = {
          enabled = false;
          size = 100;
        };

        window_switcher = {
          style = "compact";
        };

        launcher = {
          layout = "simple";
          compact = true;
          categories = false;
        };
      };

      system.monitor = {
        gpu_poll_seconds = 2;
      };

      theme = {
        mode = "dark";
        source = "wallpaper";
        wallpaper_scheme = "m3-content";

        templates = {
          builtin_ids = [
            "btop"
            "gtk3"
            "gtk4"
            "kcolorscheme"
            "kitty"
            "qt"
            "alacritty"
            "foot"
            "brave"
            "luciole"
            "umbriel"
          ];
        };
      };

      widget = {
        clock = {
          format = "󰥔 {:%H:%M  %m-%d-%y}";
          capsule = false;
          capsule_fill = "#f5f5f5";
          color = "#ffffff";
        };

        active_window = {
          display = "icon_only";
          capsule = true;
          capsule_fill = "#f5f5f4";
          show_empty_label = false;
          min_length = 0;
        };

        launcher = {
          glyph = "menu-1";
          custom_image_colorize = true;
          capsule_fill = "#f5f5f5";
          scale = 1.5;
          capsule = true;
          color = "#0c0c0c";
        };

        media = {
          hide_when_no_media = true;
          title_scroll = "always";
          capsule = true;
        };

        network = {
          show_label = false;
          show_vpn_label = true;
        };

        notifications = { };

        session = {
          color = "primary";
          scale = 1.3;
        };

        spacer_1 = {
          type = "spacer";
        };

        temp = {
          show_label = false;
        };

        sysmon_2 = {
          glyph = "gpu-usage";
          show_value = false;
          show_glyph = false;
          stat = "gpu_temp";
          type = "sysmon";
          color = "#ffffff";
        };

        sysmon_3 = {
          stat = "ram_used";
          type = "sysmon";
          show_glyph = false;
          show_value = false;
          visualization = "gauge";
          color = "#ffffff";
        };

        tray = {
          capsule = false;
        };

        volume = {
          show_label = false;
        };

        workspaces = {
          active_pill_size = 2.5;
          focused_color = "primary";
          occupied_color = "#EEEEEE";
          empty_color = "#7d9e92";
          capsule = false;
          show_labels = false;
          capsule_fill = "#e199b2";
          inactive_pill_size = 1.0;
          pill_scale = 0.8;
        };

        separator = {
          type = "text";
          text = "|";
        };

        separator-1 = {
          type = "text";
          text = "-";
        };

        separator-2 = {
          type = "text";
          text = "";
        };

        separator-custom = {
          type = "text";
          text = "󰨕";
        };

        memory = {
          type = "text";
          text = "";
        };
      };

      wallpaper = {
        enabled = true;
        directory = "/home/pakel/Pictures";
        fill_color = "#111111";

        default = {
          path = "/home/pakel/Pictures/v1.png";
        };
      };

      dock = {
        enabled = false;
        icon_size = 30;
        concave_edge_corners = false;
        show_dots = true;
        radius = 0;
        # radius_bottom_left = 0;
        # radius_bottom_right = 0;
      };
    };
  };

  programs.umbriel = {
    enable = true;
    settings = {
      general = {
        # Karena programs.noctalia.systemd.enable = true sudah aktif,
        # cukup sinkronkan environment agar systemd user service Noctalia langsung jalan.
        autostart = [
          "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=umbriel"
        ];
      };

      workspace = [
        { name = "1"; }
        { name = "2"; }
        { name = "3"; }
        { name = "4"; }
        { name = "5"; }
      ];

      layout = {
        struts = {
          left = 20;
          right = 20;
          top = 50;
          bottom = 50;
        };
        mode = "master";
      };

      appearance = {
        prefer_no_csd = true;
        border_width = 2;
        corner_radius = 0;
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

      colors = {
        border = {
          focused = "#42301DFF";
          unfocused = "#EED1DBFF";
        };
      };

      keybinds = {
        # Aplikasi & Noctalia
        "Mod+Return" = "spawn kitty";
        "Mod+Space" = "spawn noctalia msg panel-open launcher";
        "Mod+Shift+W" = "spawn noctalia msg panel-open wallpaper";
        "Mod+P" = "spawn hyprpicker -a -n";
        "Print" = "spawn noctalia msg screenshot-region";
        "Mod+Print" = "spawn noctalia msg screenshot-fullscreen";
        "Mod+Escape" = "spawn noctalia msg panel-toggle session";

        # Kontrol Audio (PipeWire / wpctl)
        "XF86AudioRaiseVolume" = "spawn wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+";
        "XF86AudioLowerVolume" = "spawn wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
        "XF86AudioMute" = "spawn wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        "XF86AudioMicMute" = "spawn wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";

        # Manajemen Jendela Dasar
        "Mod+Left" = "window-focus-left";
        "Mod+Right" = "window-focus-right";
        "Mod+Q" = "window-close";
        "Mod+Control+Left" = "window-swap-previous";

        # Pindah Workspace (1-4)
        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";

        # Pindahkan Jendela ke Workspace (1-4)
        "Mod+Shift+1" = "window-move-to-workspace 1";
        "Mod+Shift+2" = "window-move-to-workspace 2";
        "Mod+Shift+3" = "window-move-to-workspace 3";
        "Mod+Shift+4" = "window-move-to-workspace 4";
        "Mod+Shift+5" = "window-move-to-workspace 5";

        # Utils
        "Mod+Backspace" = "spawn umbriel msg cheatsheet-toggle";
      };

      window_rule = [
        {
          blur = true;
          blur_optimized = true;
        }
        {
          match.app_id = "^dev.noctalia.Noctalia$";
          default_floating = true;
          default_floating_size_px = {
            width = 800;
            height = 600;
          };
        }
      ];

      layer_rule = [
        {
          match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd)$";
          blur = true;
          blur_ignore_alpha = 0.6;
          blur_optimized = false;
        }
      ];
    };
  };

  home.packages = with pkgs; [
    kitty
    satty
    nordic
    wl-clipboard
    hyprpicker
  ];
}
