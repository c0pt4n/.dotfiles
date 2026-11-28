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
      prompt = {
        paste = "full";
      };
    };
    settings = {
      permission = {
        bash = "ask";
      };
    };
  };
}
