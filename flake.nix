{
  description = "Winter's generic Home Manager & Nix-on-Droid flake";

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
    matugen.url = "github:InioX/Matugen";

    nix-on-droid = {
      url = "github:nix-community/nix-on-droid";
    };
  };

  outputs = { self, nixpkgs, home-manager, nix-on-droid, nixcord, catppuccin, noctalia, nsticky, cava-bg, matugen, ... }@inputs:
    let
      lib = nixpkgs.lib;
      supportedSystems = [ "x86_64-linux" "aarch64-linux" ];

      mkHome = system: modules:
        home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
          extraSpecialArgs = { inherit inputs; };
          inherit modules;
        };

      baseModule = ./modules/cli-shared.nix;

      desktopModule = {
        imports = [
          ./profiles/desktop.nix
          noctalia.homeModules.default
          nixcord.homeModules.nixcord
          catppuccin.homeModules.catppuccin
          nsticky.homeModules.default
          cava-bg.homeManagerModules.cava-bg
          matugen.nixosModules.default
        ];
        my.preset = lib.mkDefault "desktop";
      };

      userFiles = lib.filterAttrs
        (name: type: type == "regular" && lib.hasSuffix ".nix" name && name != "default.nix")
        (builtins.readDir ./users);

      userModules = lib.mapAttrs'
        (file: _:
          let
            username = lib.removeSuffix ".nix" file;
          in
          lib.nameValuePair username {
            imports = [
              desktopModule
              ./users/${file}
            ];
            home.username = lib.mkDefault username;
            home.homeDirectory = lib.mkDefault "/home/${username}";
            home.stateVersion = lib.mkDefault "26.05";
          }
        )
        userFiles;

      mkDesktopUser = { username, system ? "x86_64-linux", modules ? [ ] }:
        mkHome system (
          [
            desktopModule
            {
              home.username = lib.mkDefault username;
              home.homeDirectory = lib.mkDefault "/home/${username}";
              home.stateVersion = lib.mkDefault "26.05";
            }
          ]
          ++ modules
        );

      extendUser = { username, system ? "x86_64-linux", modules ? [ ] }:
        mkHome system ([ userModules.${username} ] ++ modules);

      legacyPackages = lib.genAttrs supportedSystems (system: {
        homeConfigurations = lib.mapAttrs (_: mod: mkHome system [ mod ]) userModules;
      });
    in
    {
      lib = {
        inherit mkHome mkDesktopUser extendUser supportedSystems;
      };

      homeModules = {
        base = baseModule;
        desktop = desktopModule;
        users = userModules;
      };

      inherit legacyPackages;
      homeConfigurations = legacyPackages."x86_64-linux".homeConfigurations;

      nixOnDroidConfigurations.default = nix-on-droid.lib.nixOnDroidConfiguration {
        pkgs = import nixpkgs {
          system = "aarch64-linux";
          config.allowUnfree = true;
          overlays = [ nix-on-droid.overlays.default ];
        };
        home-manager-path = home-manager.outPath;
        modules = [
          ({ pkgs, ... }: {
            environment.etcBackupExtension = ".bak";
            system.stateVersion = "24.05";
            time.timeZone = "Asia/Kolkata";
            user.shell = "${pkgs.zsh}/bin/zsh";

            android-integration = {
              termux-setup-storage.enable = true;
              termux-wake-lock.enable = true;
              termux-wake-unlock.enable = true;
            };

            nix = {
              package = (import nix-on-droid.inputs.nixpkgs { system = "aarch64-linux"; }).nix;
              extraOptions = ''
                experimental-features = nix-command flakes
              '';
            };

            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "hm-bak";
              extraSpecialArgs = { inherit inputs; };
              config = import ./hosts/droid.nix;
            };

            environment.packages = with pkgs; [
              git
              openssh
              curl
              which
              procps
              diffutils
              findutils
              util-linux
              gnugrep
              gnused
              gnutar
              gzip
              bzip2
              xz

              (writeShellScriptBin "sshd-start" ''
                set -euo pipefail
                SSHD_DIR="$HOME/.ssh/sshd"
                mkdir -p "$SSHD_DIR"
                chmod 700 "$HOME/.ssh" "$SSHD_DIR"

                if [ ! -f "$SSHD_DIR/ssh_host_ed25519_key" ]; then
                  ${openssh}/bin/ssh-keygen -t ed25519 -f "$SSHD_DIR/ssh_host_ed25519_key" -N ""
                fi

                exec ${openssh}/bin/sshd -f /dev/null -D -e \
                  -o "HostKey=$SSHD_DIR/ssh_host_ed25519_key" \
                  -o "Port=8023" \
                  -o "PidFile=none" \
                  -o "StrictModes=no" \
                  -o "PubkeyAuthentication=yes" \
                  -o "PasswordAuthentication=no" \
                  -o "KbdInteractiveAuthentication=no" \
                  -o "UsePAM=no"
              '')
            ];
          })
        ];
      };
    };
}
