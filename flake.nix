{
  description = "C0pt4n's NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri-scratchpad-flake = {
      url = "github:gvolpe/niri-scratchpad";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia/cachix";
      # inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    emacs-overlay = {
      url = "github:nix-community/emacs-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    burpsuitepro = {
      url = "github:c0pt4n/Burpsuite-Professional";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    elyprismlauncher = {
      url = "github:ElyPrismLauncher/Launcher?ref=release-11.x";
      # inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    disko,
    ...
  } @ inputs: let
    mkSystem = {
      host,
      user,
    }:
      nixpkgs.lib.nixosSystem {
        specialArgs = {
          inherit inputs;
          custom = {
            systemInfo = {
              inherit host user;
              stateVersion = "26.11";
            };
          };
        };
        modules = [
          disko.nixosModules.disko
          home-manager.nixosModules.home-manager
          ./modules
          ./hosts/${host}
        ];
      };
  in {
    nixosConfigurations = {
      kraken = mkSystem {
        host = "kraken";
        user = "omar";
      };
    };
  };
}
