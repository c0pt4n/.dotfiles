{
  pkgs,
  lib,
  ...
}:
{
  services.podman = {
    enable = true;
    settings = {
      registries.search = [ "docker.io" ];
      containers.engine.compose_providers = [
        (lib.getExe pkgs.podman-compose)
        (lib.getExe pkgs.docker-compose)
      ];
    };
  };
}
