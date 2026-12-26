{ inputs, ... }: {
  imports = [ inputs.nix-index-database.nixosModules.default ];

  programs.nix-ld.enable = true;
  programs.nix-index.enable = true;
  programs.nix-index-database = {
    enable = true;
    comma.enable = true;
  };
}
