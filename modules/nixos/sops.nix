{
  pkgs,
  inputs,
  custom,
  ...
}:
let
  secretsDir = ../../secrets;
in
{
  imports = [ inputs.sops-nix.nixosModules.sops ];

  environment.systemPackages = with pkgs; [
    age
    sops
    ssh-to-age
  ];

  sops = {
    defaultSopsFile = "${secretsDir}/${custom.systemInfo.host}.yaml";
    age.keyFile = "/var/lib/sops-nix/key.txt";
  };
}
