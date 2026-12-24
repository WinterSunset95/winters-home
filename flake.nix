{
  description = "Winter's home manager environment";

  nixConfig = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Desktop-only inputs
    nixcord = {
      url = "github:kaylorben/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    catppuccin = {
      url = "github:catppuccin/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    nsticky.url = "github:lonerOrz/nsticky";
    cava-bg.url = "github:leriart/cava-bg";

    nix-on-droid = {
      url = "github:nix-community/nix-on-droid/release-24.05";
    };
  };

  outputs = { self, nixpkgs, home-manager, nix-on-droid, nixcord, catppuccin, noctalia, nsticky, cava-bg, ... }@inputs:
    let
      desktopModules = [
        noctalia.homeModules.default
        nixcord.homeModules.nixcord
        catppuccin.homeModules.catppuccin
        nsticky.homeModules.default
        cava-bg.homeManagerModules.cava-bg
      ];

      mkHome = system: modules:
        home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
          extraSpecialArgs = { inherit inputs; };
          inherit modules;
        };

      homeModules = {
        autumn = {
          imports = [ ./hosts/autumn.nix ] ++ desktopModules;
        };
        steven = {
          imports = [ ./hosts/steven.nix ] ++ desktopModules;
        };
      };
    in
    {
      # Exposed for downstream/private wrapper flakes
      lib = {
        inherit mkHome;
      };
      inherit homeModules;

      # Desktop Profiles
      homeConfigurations."autumn" = mkHome "x86_64-linux" [
        homeModules.autumn
      ];

      homeConfigurations."steven" = mkHome "x86_64-linux" [
        homeModules.steven
      ];

      # Phone / Nix-on-Droid Profile
      homeConfigurations."droid" = mkHome "aarch64-linux" [
        ./hosts/droid.nix
      ];

      # Phone Profile (Nix-on-Droid aarch64)
      nixOnDroidConfigurations.default = nix-on-droid.lib.nixOnDroidConfiguration {
        pkgs = import nixpkgs {
          system = "aarch64-linux";
          config.allowUnfree = true;
        };
        home-manager-path = home-manager.outPath;
        modules = [
          ({ pkgs, ... }: {
            system.stateVersion = "24.05";
            user.shell = "${pkgs.zsh}/bin/zsh";

            nix.package = (import nix-on-droid.inputs.nixpkgs { system = "aarch64-linux"; }).nix;

            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = { inherit inputs; };
              config = import ./hosts/droid.nix;
            };
          })
        ];
      };
    };
}

