{
  config,
  ...
}:
{
  programs.direnv = {
    enable = true;
    silent = false;
    enableGitIntegration = config.programs.git.enable;
  };
}
