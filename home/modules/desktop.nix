{
  inputs,
  pkgs,
  ...
}:

{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  home.pointerCursor = {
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
          "separator"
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
        background_opacity = 1;
        padding = 15;
        border_width = 0;
        position = "top";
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
        source = "community";
        community_palette = "Oxocarbon";
        wallpaper_scheme = "m3-fruit-salad";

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
            "chromium-based"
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
          color = "#f28fad";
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
          focused_color = "#ffffff";
          occupied_color = "#eeeeee";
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

  # Tema labwc kustom: Oxocarbon Dark
  xdg.dataFile."themes/Oxocarbon-Dark/openbox-3/themerc".text = ''
    # Ukuran border & padding
    border.width: 2
    padding.width: 6
    padding.height: 4
    window.label.text.justify: center

    # Jendela Aktif (Border biru Oxocarbon #78a9ff, background #161616)
    window.active.border.color: #00000000
    window.active.title.bg.color: #161616
    window.active.label.text.color: #f2f4f8
    window.active.button.unpressed.image.color: #dde1e6
    window.active.button.hover.image.color: #78a9ff
    window.active.button.close.hover.image.color: #ee5396

    # Jendela Tidak Aktif (Border abu-abu gelap #393939)
    window.inactive.border.color: #00000000
    window.inactive.title.bg.color: #161616
    window.inactive.label.text.color: #525252
    window.inactive.button.unpressed.image.color: #525252

    # Menu Klik Kanan
    menu.border.width: 2
    menu.border.color: #393939
    menu.items.bg.color: #161616
    menu.items.text.color: #f2f4f8
    menu.items.active.bg.color: #262626
    menu.items.active.text.color: #78a9ff
    menu.separator.width: 1
    menu.separator.padding.width: 6
    menu.separator.padding.height: 4
    menu.separator.color: #262626

    # OSD (Alt+Tab Window Switcher & Workspace Switcher)
    osd.bg.color: #161616
    osd.border.width: 2
    osd.border.color: #00000000
    osd.label.text.color: #f2f4f8
    osd.workspace-switcher.boxes.width: 20
    osd.workspace-switcher.boxes.height: 20

    # Overlay saat Tiling (SnapToEdge / SnapToRegion)
    snapping.overlay.region.bg.enabled: yes
    snapping.overlay.region.bg.color: #78a9ff33
    snapping.overlay.region.border.enabled: yes
    snapping.overlay.region.border.width: 2
    snapping.overlay.region.border.color: #00000000
    snapping.overlay.edge.bg.enabled: yes
    snapping.overlay.edge.bg.color: #be95ff33
    snapping.overlay.edge.border.enabled: yes
    snapping.overlay.edge.border.width: 2
    snapping.overlay.edge.border.color: #00000000
  '';

  wayland.windowManager.labwc = {
    enable = true;

    # Sinkronisasi environment Wayland agar layanan systemd Noctalia otomatis jalan
    autostart = [
      "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=wlroots"
    ];

    environment = [
      "XCURSOR_THEME=Bibata-Modern-Ice"
      "XCURSOR_SIZE=24"
    ];

    # Pengaturan dasar & keybinding (menghasilkan ~/.config/labwc/rc.xml)
    rc = {
      placement = {
        policy = "center";
      };

      theme = {
        name = "Oxocarbon-Dark";
        cornerRadius = 8;
        keepBorder = "yes";
        font = {
          "@name" = "CaskaydiaCove Nerd Font";
          "@size" = "12";
        };
      };

      windowRules.windowRule = [
        {
          "@identifier" = "*";
        }
      ];

      desktops = {
        number = 4;
      };

      regions.region = [
        {
          "@name" = "top-left";
          "@x" = "0%";
          "@y" = "0%";
          "@width" = "50%";
          "@height" = "50%";
        }
        {
          "@name" = "top-right";
          "@x" = "50%";
          "@y" = "0%";
          "@width" = "50%";
          "@height" = "50%";
        }
        {
          "@name" = "bottom-left";
          "@x" = "0%";
          "@y" = "50%";
          "@width" = "50%";
          "@height" = "50%";
        }
        {
          "@name" = "bottom-right";
          "@x" = "50%";
          "@y" = "50%";
          "@width" = "50%";
          "@height" = "50%";
        }
      ];

      keyboard = {
        default = true; # Tetap sertakan keybinding standar labwc (Alt+Tab, dll.)
        keybind = [
          # Super + Enter -> Buka Kitty
          {
            "@key" = "W-Return";
            action = {
              "@name" = "Execute";
              "@command" = "kitty";
            };
          }

          # Super + Space -> Buka Launcher
          {
            "@key" = "W-Space";
            action = {
              "@name" = "Execute";
              "@command" = "noctalia msg panel-open launcher";
            };
          }

          # Super + Space + W -> Seleksi Wallpaper
          {
            "@key" = "W-S-w";
            action = {
              "@name" = "Execute";
              "@command" = "noctalia msg panel-open wallpaper";
            };
          }

          # Kontrol Volume (PipeWire / wpctl)
          {
            "@key" = "XF86AudioRaiseVolume";
            action = {
              "@name" = "Execute";
              "@command" = "wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+";
            };
          }
          {
            "@key" = "XF86AudioLowerVolume";
            action = {
              "@name" = "Execute";
              "@command" = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
            };
          }
          {
            "@key" = "XF86AudioMute";
            action = {
              "@name" = "Execute";
              "@command" = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
            };
          }
          {
            "@key" = "XF86AudioMicMute";
            action = {
              "@name" = "Execute";
              "@command" = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
            };
          }

          # Super + P -> Hyprpicker
          {
            "@key" = "W-p";
            action = {
              "@name" = "Execute";
              "@command" = "hyprpicker -a -n";
            };
          }

          {
            "@key" = "Print";
            action = {
              "@name" = "Execute";
              "@command" = "noctalia msg screenshot-region";
            };
          }

          {
            "@key" = "W-Print";
            action = {
              "@name" = "Execute";
              "@command" = "noctalia msg screenshot-fullscreen";
            };
          }

          {
            "@key" = "W-Escape";
            action = {
              "@name" = "Execute";
              "@command" = "noctalia msg panel-toggle session";
            };
          }

          # Super + Q -> Tutup jendela aktif
          {
            "@key" = "W-q";
            action."@name" = "Close";
          }
          # Super + F -> Toggle Maximize
          {
            "@key" = "W-f";
            action."@name" = "ToggleMaximize";
          }
          # Super + Shift + E -> Keluar dari labwc
          {
            "@key" = "W-S-e";
            action."@name" = "Exit";
          }
          # Super + Shift + F -> Toogle fullscreen
          {
            "@key" = "W-S-f";
            action."@name" = "ToggleFullscreen";
          }

          # Tiling Kiri / Kanan / Atas / Bawah (tekan lagi untuk kembali normal)
          {
            "@key" = "W-h";
            action = {
              "@name" = "ToggleSnapToEdge";
              "@direction" = "left";
            };
          }
          {
            "@key" = "W-l";
            action = {
              "@name" = "ToggleSnapToEdge";
              "@direction" = "right";
            };
          }
          {
            "@key" = "W-k";
            action = {
              "@name" = "ToggleSnapToEdge";
              "@direction" = "up";
            };
          }
          {
            "@key" = "W-j";
            action = {
              "@name" = "ToggleSnapToEdge";
              "@direction" = "down";
            };
          }

          # Snap ke 4 kuadran (tekan lagi untuk kembali normal)
          {
            "@key" = "W-C-u";
            action = {
              "@name" = "ToggleSnapToRegion";
              "@region" = "top-left";
            };
          }
          {
            "@key" = "W-C-i";
            action = {
              "@name" = "ToggleSnapToRegion";
              "@region" = "top-right";
            };
          }
          {
            "@key" = "W-C-n";
            action = {
              "@name" = "ToggleSnapToRegion";
              "@region" = "bottom-left";
            };
          }
          {
            "@key" = "W-C-m";
            action = {
              "@name" = "ToggleSnapToRegion";
              "@region" = "bottom-right";
            };
          }

          # Kembalikan jendela ke ukuran & posisi normal (Super + u)
          {
            "@key" = "W-u";
            action."@name" = "UnSnap";
          }

          # Perbesar jendela sampai menyentuh tepi/jendela lain (Super + Shift + h/j/k/l)
          {
            "@key" = "W-S-h";
            action = {
              "@name" = "GrowToEdge";
              "@direction" = "left";
            };
          }
          {
            "@key" = "W-S-l";
            action = {
              "@name" = "GrowToEdge";
              "@direction" = "right";
            };
          }
          {
            "@key" = "W-S-k";
            action = {
              "@name" = "GrowToEdge";
              "@direction" = "up";
            };
          }
          {
            "@key" = "W-S-j";
            action = {
              "@name" = "GrowToEdge";
              "@direction" = "down";
            };
          }

          # Pindah Workspace (Super + 1..4)
          {
            "@key" = "W-1";
            action = {
              "@name" = "GoToDesktop";
              "@to" = "1";
            };
          }
          {
            "@key" = "W-2";
            action = {
              "@name" = "GoToDesktop";
              "@to" = "2";
            };
          }
          {
            "@key" = "W-3";
            action = {
              "@name" = "GoToDesktop";
              "@to" = "3";
            };
          }
          {
            "@key" = "W-4";
            action = {
              "@name" = "GoToDesktop";
              "@to" = "4";
            };
          }

          # Pindahkan jendela ke Workspace (Super + Shift + 1..4)
          {
            "@key" = "W-S-1";
            action = {
              "@name" = "SendToDesktop";
              "@to" = "1";
              "@follow" = "yes";
            };
          }
          {
            "@key" = "W-S-2";
            action = {
              "@name" = "SendToDesktop";
              "@to" = "2";
              "@follow" = "yes";
            };
          }
          {
            "@key" = "W-S-3";
            action = {
              "@name" = "SendToDesktop";
              "@to" = "3";
              "@follow" = "yes";
            };
          }
          {
            "@key" = "W-S-4";
            action = {
              "@name" = "SendToDesktop";
              "@to" = "4";
              "@follow" = "yes";
            };
          }

          # Resize jendela per 40px (Super + Alt + h/j/k/l)
          {
            "@key" = "W-A-l";
            action = {
              "@name" = "ResizeRelative";
              "@right" = "40";
            };
          }
          {
            "@key" = "W-A-h";
            action = {
              "@name" = "ResizeRelative";
              "@right" = "-40";
            };
          }
          {
            "@key" = "W-A-j";
            action = {
              "@name" = "ResizeRelative";
              "@bottom" = "40";
            };
          }
          {
            "@key" = "W-A-k";
            action = {
              "@name" = "ResizeRelative";
              "@bottom" = "-40";
            };
          }

          # Opsional: Mode resize interaktif (Super + R, lalu gunakan tombol panah & Enter)
          {
            "@key" = "W-r";
            action."@name" = "Resize";
          }
        ];
      };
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
