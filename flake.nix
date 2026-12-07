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

    nix-on-droid = {
      url = "github:nix-community/nix-on-droid";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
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
  };

  outputs = { self, nixpkgs, home-manager, nixcord, catppuccin, noctalia, nsticky, cava-bg, ... }@inputs: 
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
    };
}
