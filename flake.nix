{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=release-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    # Colors
    nix-colors.url = "github:misterio77/nix-colors";

    # Home manager
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # GUI
    noctalia = { url = "github:noctalia-dev/noctalia/cachix"; };
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Misc 
    nixos-hardware.url = "github:nixos/nixos-hardware";
    impermanence.url = "github:nix-community/impermanence";
    hoopsnake.url = "github:boinkor-net/hoopsnake";
    Neve.url = "github:triserden/Neve";
    nixvim = {
      url = "github:nix-community/nixvim";
      # If you are not running an unstable channel of nixpkgs, select the corresponding branch of Nixvim.
      # url = "github:nix-community/nixvim/nixos-26.05";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    secrets = {
      url = "git+ssh://git@github.com/triserden/.secrets?ref=v1&shallow=1";
    };

    compose2nix.url = "github:Triserden/compose2nix-module?ref=rebase-pr";
  };

  nixConfig = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys =
      [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  };

  outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, nix-colors, disko
    , sops-nix, nixos-hardware, impermanence, compose2nix, ... }@inputs:
    let inherit (self) outputs;
    in {
      nixosConfigurations = {
        megumi = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs outputs; };
          modules = [
            ./hosts/megumi

            home-manager.nixosModules.home-manager
            inputs.nixvim.nixosModules.nixvim
            inputs.noctalia-greeter.nixosModules.default
            inputs.noctalia.nixosModules.default
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = { inherit nix-colors inputs; };
              };
            }
          ];
        };
        ninym = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs outputs; };
          modules = [
            ./hosts/ninym

            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = { inherit nix-colors inputs; };
              };
            }
          ];
        };
        mai = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs outputs; };
          modules = [
            ./hosts/mai
            compose2nix.nixosModules.compose-containers
            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = { inherit nix-colors inputs; };
              };
            }
          ];
        };
        sora = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs outputs; };
          modules = [
            ./hosts/sora

            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = { inherit nix-colors inputs; };
              };
            }
          ];
        };
      };
    };
}
