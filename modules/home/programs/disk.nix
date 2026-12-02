{
  pkgs,
  lib,
  ...
}: {
  services.udiskie = {
    enable = true;
    package = pkgs.udiskie;
    settings = {
      program_options = {
        tray = "auto";
        notify = true;
        terminal = lib.getExe pkgs.xdg-terminal-exec;
        file_manager = lib.getExe' pkgs.xdg-utils "xdg-open";
      };
    };
  };
}
