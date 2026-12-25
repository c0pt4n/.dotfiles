{
  inputs,
  pkgs,
  lib,
  config,
  osConfig ? { },
  ...
}:
let
  cfg = config.programs.noctalia;
  plugins = cfg.settings.plugins.enabled;
  ppcBin = lib.getExe' pkgs.power-profiles-daemon "powerprofilesctl";
  passmenuBin = "${config.xdg.binHome}/passmenu";
  kanshiBin = lib.getExe' config.services.kanshi.package "kanshictl";
  kanshiOutputs =
    config.services.kanshi.settings |> lib.map (e: e.output or null) |> lib.filter (o: o != null);
  kanshiProfiles =
    config.services.kanshi.settings
    |> lib.map (e: e.profile.name or null)
    |> lib.filter (n: n != null)
    |> lib.concatStringsSep "\\n";
in
{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  home.packages =
    lib.optional cfg.settings.brightness.enable_ddcutil pkgs.ddcutil
    ++ lib.optional (lib.elem "noctalia/bongocat" plugins) pkgs.evtest
    ++ lib.optional (lib.elem "oldirtty/color_picker" plugins) pkgs.hyprpicker;

  programs.noctalia = {
    enable = true;
    settings = {
      nightlight.enabled = true;
      location = {
        address = "Cairo, Egypt";
      };
      theme = {
        mode = "dark";
        wallpaper_scheme = "soft";
      };
      audio = {
        enable_sounds = true;
        enable_overdrive = true;
        sound_volume = 1.0;
      };
      dock = {
        reserve_space = false;
        show_dots = true;
        smart_auto_hide = true;
        launcher_position = "end";
      };
      battery = {
        warning_threshold = 20;
      };
      brightness = {
        enable_ddcutil = true;
        sync_all_monitors = true;
      };
      shell = {
        readline_shortcuts = true;
        clipboard_auto_paste = "off";
        polkit_agent = true;
        screen_time_enabled = true;
        shadow.alpha = 0.15;
        greeter_sync = {
          auto_sync = true;
          privilege_command = "pkexec";
        };
        panel = {
          open_near_click_control_center = true;
          open_near_click_session = true;
        };
        session = {
          actions = [
            {
              action = "lock";
              shortcut = "l";
            }
            {
              action = "logout";
              shortcut = "q";
            }
            {
              action = "lock_and_suspend";
              shortcut = "s";
            }
            {
              action = "command";
              command = "systemctl hibernate";
              glyph = "hibernate";
              label = "Hibernate";
              shortcut = "z";
            }
            {
              action = "reboot";
              shortcut = "r";
              variant = "destructive";
            }
            {
              action = "shutdown";
              shortcut = "d";
              variant = "destructive";
            }
          ];
        };
        screenshot = {
          confirm_region = true;
          directory = "${config.xdg.userDirs.pictures}/screenshots";
          filename_pattern = "screenshot_%Y%m%d-%H%M%S";
        };
        launcher = {
          auto_paste = "off";
          fetch_exchange_rates = false;
          dmenu.entry = {
            passmenu = lib.mkIf config.programs.password-store.enable {
              label = "Passwords";
              glyph = "lock";
              prefix = "pass";
              global = false;
              freeform = false;
              command = "${passmenuBin} -l";
              exec = "${passmenuBin} {selection}";
            };
            power-profiles = lib.mkIf (osConfig.services.power-profiles-daemon.enable or false) {
              label = "Power Profiles";
              glyph = "bolt";
              prefix = "power";
              global = false;
              freeform = false;
              command = "${ppcBin} list | sed -n 's/^\\(\\s\\|\\*\\)\\s\\(.*\\):$/\\2/p'";
              exec = "${ppcBin} set '{selection}'";
            };
            display-profiles = lib.mkIf config.services.kanshi.enable {
              label = "Display Profiles";
              glyph = "device-desktop";
              prefix = "disp";
              global = false;
              freeform = false;
              command = "printf '${kanshiProfiles}'";
              exec = "${kanshiBin} switch '{selection}'";
            };
          };
        };
      };
      osd = {
        position_vertical = "top_right";
      };
      wallpaper = {
        fill_mode = "stretch";
        fill_color = "surface";
        directory = "${config.xdg.userDirs.pictures}/wallpapers";
      };
      keybinds = {
        up = [
          "Up"
          "Ctrl+k"
        ];
        down = [
          "Down"
          "Ctrl+j"
        ];
        left = [
          "Left"
          "Ctrl+h"
        ];
        right = [
          "Right"
          "Ctrl+l"
        ];
        tab_next = [
          "Tab"
          "Ctrl+n"
        ];
        tab_previous = [
          "Shift+ISO_Left_Tab"
          "Ctrl+p"
        ];
        copy = [ "Ctrl+Shift+c" ];
        save = [ "Ctrl+Shift+s" ];
        cancel = [
          "Escape"
          "Ctrl+c"
          "Ctrl+g"
        ];
      };
      idle = {
        pre_action_fade_seconds = 10;
        behavior = {
          lock = {
            action = "lock";
            timeout = 10 * 60;
          };
          screen-off = {
            action = "screen_off";
            timeout = 15 * 60;
          };
          suspend = {
            action = "lock_and_suspend";
            timeout = 20 * 60;
          };
        };
      };
      bar.default = {
        capsule = true;
        concave_edge_corners = false;
        font_weight = 600;
        margin_ends = 0;
        radius = 0;
        start = [
          "launcher"
          "workspaces"
        ];
        center = [
          "clock"
          "privacy"
        ];
        end = [
          "group:g1"
          "group:g2"
          "group:g3"
          "group:g4"
        ];
        capsule_group = [
          {
            id = "g1";
            members = [
              "media"
              "cat"
            ];
          }
          {
            id = "g2";
            members = [
              "notifications"
              "tray"
            ];
          }
          {
            id = "g3";
            members = [
              "network"
              "bluetooth"
              "volume"
              "battery"
            ];
          }
          {
            id = "g4";
            members = [
              "clipboard"
              "color-picker"
              "screenshot"
              "recorder"
              "control-center"
            ];
          }
        ];
      };
      lockscreen.fingerprint = false;
      widget = {
        volume.show_label = false;
        network.show_label = false;
        launcher.glyph = "ankh";
        workspaces = {
          capsule_padding = 6;
          capsule_radius = 4;
          empty_color = "on_surface";
          focused_color = "hover";
          hide_when_empty = true;
          labels_only_when_occupied = true;
          occupied_color = "on_surface";
          style = "minimal";
        };
        media = {
          hide_when_no_media = true;
        };
        clock = {
          anchor = true;
          format = "{:%a %H:%M}";
          tooltip_format = "{:%d %b (W%U)}";
          capsule_radius = 4;
          capsule_padding = 10;
        };
        privacy = {
          active_color = "error";
          hide_inactive = true;
        };
        tray = {
          drawer = true;
        };
        cat = {
          type = "noctalia/bongocat:cat";
          tappy_mode = true;
          audio_spectrum = true;
          use_mpris_filter = true;
          executable_path = lib.getExe pkgs.evtest;
        };
        recorder = {
          type = "noctalia/screen_recorder:recorder";
        };
        color-picker = {
          type = "oldirtty/color_picker:widget";
        };
      };
      lockscreen = {
        blur_intensity = 0.0;
        tint_intensity = 0.3;
      };
      lockscreen_widgets = {
        enabled = true;
        grid = {
          cell_size = 8;
          major_interval = 4;
          visible = true;
        };
        widget =
          let
            topMargin = 72.0;
            bottomMargin = 80.0;
            stack = [
              {
                name = "clock-date";
                place = "top";
                gap = 0.0;
                type = "clock";
                box_width = 300.0;
                box_height = 40.0;
                settings = {
                  format = "{:%A, %B %e}";
                  shadow = true;
                  background = false;
                };
              }
              {
                name = "clock-time";
                place = "top";
                gap = 6.0;
                type = "clock";
                box_width = 520.0;
                box_height = 120.0;
                settings = {
                  format = "{:%H:%M}";
                  shadow = true;
                  background = false;
                };
              }
              {
                name = "login-box";
                place = "bottom";
                gap = 0.0;
                type = "login_box";
                box_width = 400.0;
                box_height = 70.0;
                settings = {
                  layout = "compact";
                  shadow = true;
                  show_caps_lock = true;
                  show_login_button = true;
                  show_keyboard_layout = true;
                  center_password_text = false;
                };
              }
            ];
            mkWidgetsForOutput =
              output:
              let
                dims = lib.splitString "x" output.mode;
                physWidth = lib.toInt (lib.elemAt dims 0);
                physHeight = lib.toInt (lib.elemAt dims 1);
                scale = output.scale or 1.0;
                logicalWidth = physWidth / scale;
                logicalHeight = physHeight / scale;
                group = place: stack |> lib.filter (w: w.place == place);
                mk =
                  w: cy:
                  lib.nameValuePair "${w.name}@${output.criteria}" (
                    lib.removeAttrs w [
                      "name"
                      "place"
                      "gap"
                    ]
                    // {
                      output = output.criteria;
                      cx = logicalWidth / 2.0;
                      inherit cy;
                    }
                  );
                top =
                  (group "top")
                  |>
                    lib.foldl'
                      (acc: w: {
                        y = acc.y + w.gap + w.box_height;
                        items = acc.items ++ [ (mk w (acc.y + w.gap + w.box_height / 2.0)) ];
                      })
                      {
                        y = topMargin;
                        items = [ ];
                      };
                bottom =
                  group "bottom"
                  |> lib.reverseList
                  |>
                    lib.foldl'
                      (acc: w: {
                        y = acc.y - w.box_height - w.gap;
                        items = acc.items ++ [ (mk w (acc.y - w.box_height / 2.0)) ];
                      })
                      {
                        y = logicalHeight - bottomMargin;
                        items = [ ];
                      };
                center = group "center" |> lib.map (w: mk w (logicalHeight / 2.0));
              in
              lib.listToAttrs (top.items ++ bottom.items ++ center);
          in
          kanshiOutputs |> lib.foldl' (acc: output: acc // (mkWidgetsForOutput output)) { };
      };
      plugins = {
        auto_update = "none";
        source = [
          {
            enabled = true;
            kind = "git";
            location = "https://github.com/noctalia-dev/official-plugins";
            name = "official";
          }
          {
            enabled = true;
            kind = "git";
            location = "https://github.com/noctalia-dev/community-plugins";
            name = "community";
          }
        ];
        enabled = [
          "noctalia/bongocat"
          "noctalia/screen_recorder"
          "oldirtty/color_picker"
        ]
        ++ lib.optional osConfig.programs.niri.enable "whyoolw/sharednd";
      };
      plugin_settings = {
        "noctalia/screen_recorder" = {
          directory = "${config.xdg.userDirs.videos}/recordings";
          filename_pattern = "recording_%Y%m%d_%H%M%S";
          hide_inactive = false;
        };
        "oldirtty/color_picker" = {
          hyprpicker-lowercase = true;
        };
      };
    };
  };

  wayland.windowManager = {
    mango.settings = lib.mkIf (cfg.enable && config.wayland.windowManager.mango.enable) {
      exec_once = [ "${cfg.package}/bin/noctalia" ];
    };

    niri.extraConfig = lib.mkIf (cfg.enable && config.wayland.windowManager.niri.enable) ''
      spawn-at-startup "${cfg.package}/bin/noctalia";
    '';
  };
}
