{
  config,
  lib,
  ...
}:
let
  monitors = {
    outputs = {
      "eDP-1" = {
        mode = "1920x1080";
        scale = 1.25;
        position = null;
      };
      "HDMI-A-1" = {
        mode = "1280x1024";
        scale = 1.0;
        position = "eDP-1";
      };
    };
    profiles = {
      laptop."eDP-1" = "enable";
      monitor = {
        "eDP-1" = "enable";
        "HDMI-A-1" = "enable";
      };
      monitor-only = {
        "eDP-1" = "disable";
        "HDMI-A-1" = "enable";
      };
    };
  };

  positionOf =
    criteria:
    let
      output = monitors.outputs.${criteria};
      left = output.position;
    in
    if left == null then
      "0,0"
    else if lib.hasInfix "," left then
      left
    else
      let
        base = positionOf left |> lib.splitString ",";
        baseX = lib.elemAt base 0 |> lib.toInt;
        baseWidth = lib.elemAt (monitors.outputs.${left}.mode |> lib.splitString "x") 0 |> lib.toInt;
        x = baseX + lib.floor (baseWidth / monitors.outputs.${left}.scale);
      in
      "${lib.toString x},${lib.last base}";

  outputs =
    monitors.outputs
    |> lib.mapAttrsToList (
      criteria: spec: {
        output = {
          inherit criteria;
          inherit (spec) mode scale;
          position = positionOf criteria;
        };
      }
    );

  profiles =
    monitors.profiles
    |> lib.mapAttrsToList (
      name: members: {
        profile = {
          inherit name;
          outputs = members |> lib.mapAttrsToList (criteria: status: { inherit criteria status; });
        };
      }
    );
in
{
  services.kanshi = {
    enable = monitors.outputs != { } || monitors.profiles != { };
    settings = outputs ++ profiles;
  };
}
