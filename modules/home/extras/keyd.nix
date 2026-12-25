{
  pkgs,
  lib,
  config,
  ...
}:
{
  home.packages = [
    pkgs.keyd
  ];

  xdg.configFile."keyd/app.conf".source =
    let
      iniFormat = pkgs.formats.ini { };
      common = {
        "control.y" = "C-c";
        "control.p" = "C-v";
      };
    in
    iniFormat.generate "app.conf" {
      firefox = common;
      org-mozilla-firefox = common;
      chromium = common;
      org-chromium-chromium = common;
    };

  wayland.windowManager.mango.settings.exec_once =
    lib.mkIf config.wayland.windowManager.mango.enable
      [
        (lib.getExe' pkgs.keyd "keyd-application-mapper")
      ];

  wayland.windowManager.niri.extraConfig = lib.mkIf config.wayland.windowManager.niri.enable ''
    spawn-at-startup "${lib.getExe' pkgs.keyd "keyd-application-mapper"}"
  '';
}
