{
  config,
  lib,
  pkgs,
  ...
}:
{
  home.packages = [ pkgs.sqlite ];
  programs.opencode = {
    enable = true;
    enableMcpIntegration = true;
    cli = {
      theme = {
        name = "nord";
        mode = "system";
      };
      prompt = {
        paste = "full";
      };
      cursor = {
        blinking = false;
      };
      tabs = {
        enabled = false;
      };
    };
    settings = {
      permission = {
        bash = "ask";
      };
      plugins = lib.mkIf config.programs.tmux.enable [
        "opencode-tmux-session-status"
      ];
      formatter = true;
    };
  };
}
