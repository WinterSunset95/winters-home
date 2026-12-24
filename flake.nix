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

    wallys-privates = {
      url = "git+ssh://git@github.com/WinterSunset95/wallys-privates.git?ref=master";
      flake = false;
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
      mkHome = system: modules:
        home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
          extraSpecialArgs = { inherit inputs; };
          inherit modules;
        };
    in
    {
      nixpkgs.config.allowUnfree = true;

      # Desktop Profile
      homeConfigurations."autumn" = mkHome "x86_64-linux" [
        ./hosts/autumn.nix
        noctalia.homeModules.default
        nixcord.homeModules.nixcord
        catppuccin.homeModules.catppuccin
        nsticky.homeModules.default
        cava-bg.homeManagerModules.cava-bg
      ];

      # Desktop Profile
      homeConfigurations."steven" = mkHome "x86_64-linux" [
        ./hosts/steven.nix
        noctalia.homeModules.default
        nixcord.homeModules.nixcord
        catppuccin.homeModules.catppuccin
        nsticky.homeModules.default
        cava-bg.homeManagerModules.cava-bg
      ];

      # Phone / Nix-on-Droid Profile
      homeConfigurations."droid" = mkHome "aarch64-linux" [
        ./hosts/droid.nix
      ];

      # Phone Profile (Nix-on-Droid aarch64)
      nixOnDroidConfigurations.default = nix-on-droid.lib.nixOnDroidConfiguration {
        # pkgs = import nix-on-droid.inputs.nixpkgs {
        pkgs = import nixpkgs {
          system = "aarch64-linux";
          config.allowUnfree = true;
        };
        home-manager-path = home-manager.outPath;
        modules = [
          ({ pkgs, ... }: {

            system.stateVersion = "24.05"; # Keep whatever stateVersion your existing nix-on-droid.nix had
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
