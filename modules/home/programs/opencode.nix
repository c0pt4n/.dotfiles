{pkgs, ...}: {
  home.packages = [pkgs.sqlite];
  programs.opencode = {
    enable = true;
    enableMcpIntegration = true;
    cli = {
      theme = {
        mode = "system";
        name = "system";
      };
    };
    settings = {
      permission = {
        bash = "ask";
      };
      experimental = {
        disable_paste_summary = true;
      };
    };
  };
}
