{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    shojiwm.url = "github:bea4dev/ShojiWM/07ae95e14098b3a99de20936335edb682f7e20e8";
    ags = {
      url = "github:aylur/ags";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    scripts.url = "github:2chevskaya/scripts/64c0e2ab36f28af40842a9025ae36628ad79aaa1";
    kwybars.url = "github:naurissteins/Kwybars";
    gslapper = {
      url = "github:Nomadcxx/gSlapper";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      shojiwm,
      home-manager,
      ags,
      ...
    }@inputs:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;

      shoji-bar-2-src = pkgs.fetchFromGitHub {
        owner = "bea4dev";
        repo = "shoji-bar-2";
        rev = "92baf5ba35876295343dce2b6095de5debbb0fee";
        hash = "sha256-qDP2euj/C7+lL71/AxWm9TNEo9ZGhHnOKs8ELio5xMc=";
      };

      shoji-bar-2 = pkgs.stdenvNoCC.mkDerivation {
        pname = "shoji-bar-2";
        version = "unstable";
        src = shoji-bar-2-src;
        dontWrapQtApps = true;
        nativeBuildInputs = with pkgs; [
          wrapGAppsHook4
          gobject-introspection
          ags.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];

        buildInputs = with pkgs; [
          gjs
          glib
          gtk4
          gtk4-layer-shell
          astal.io
          astal.astal4
          astal.apps
          astal.battery
          astal.network
          networkmanager
          astal.notifd
          astal.mpris
          astal.wireplumber
          astal.powerprofiles
          astal.tray
          papirus-icon-theme
        ];

        installPhase = ''
          runHook preInstall
          mkdir -p $out/bin
          ags bundle app.tsx $out/bin/shoji-bar-2
          runHook postInstall
        '';

        preFixup = ''
          gappsWrapperArgs+=(
            --prefix PATH : ${
              pkgs.lib.makeBinPath [
                pkgs.networkmanager
                pkgs.bluez
                pkgs.util-linux
                pkgs.brightnessctl
                pkgs.cliphist
                pkgs.wl-clipboard
                pkgs.imagemagick
              ]
            }
          )
        '';

        meta = with pkgs.lib; {
          description = "shoji-bar-2 - default desktop shell for ShojiWM";
          homepage = "https://github.com/bea4dev/shoji-bar-2";
          license = licenses.mit;
          platforms = platforms.linux;
        };
      };
    in
    {
      nixosConfigurations.ananasik = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs shoji-bar-2; };
        modules = [
          ./configuration.nix
          ./hardware-configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.extraSpecialArgs = { inherit inputs; };

            home-manager.users.ananasik = { pkgs, lib, ... }: {
              imports = [
                ./home/desktop-entries.nix
              ];
              home.stateVersion = "26.11";
              home.packages = with pkgs; [
                stow
                inputs.scripts.packages.${pkgs.stdenv.hostPlatform.system}.default
                inputs.ags.packages.${pkgs.stdenv.hostPlatform.system}.agsFull
                inputs.gslapper.packages.${pkgs.stdenv.hostPlatform.system}.gslapper 
              ];

              # do not save old states
              programs.nh = {
                enable = true;
                clean = {
                  enable = true;
                  extraArgs = "--keep 5";
                };
              };

              # git
              programs.git = {
                enable = true;
                lfs.enable = true;
                package = pkgs.git.override { withLibsecret = true; };
                settings = {
                  user = {
                    name = "2chevskaya";
                    email = "a.2chevskaya@gmail.com";
                  };

                  credential.helper = "libsecret";
                };
              };

              programs.cava = {
                enable = true;
                settings = {
                  input = {
                    method = "pulse";
                  };
                };
              };

              # pointer cursos theme
              home.pointerCursor = {
                enable = true;
                package = pkgs.bibata-cursors;
                name = "Bibata-Modern-Ice";
                size = 24;
                gtk.enable = true;
              };

              # gtk
              gtk = {
                enable = true;
                iconTheme = {
                  name = "Papirus-Dark";
                  package = pkgs.papirus-icon-theme;
                };
              };

              # mpd
              services.mpd-mpris = {
                enable = true;
                settings = {
                  host = "127.0.0.1";
                  network = "tcp";
                };
              };

              services.mpd = {
                enable = true;
                musicDirectory = "/home/ananasik/Music";
                extraConfig = ''
                  audio_output {
                    type "pulse"
                    name "My PulseAudio"
                  }
                '';
              };

              home.activation.clone-dotfiles = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
                export PATH="${pkgs.openssh}/bin:${pkgs.stow}/bin:$PATH"

                dotfiles_dir="$HOME/dotfiles"

                if [ ! -d "$dotfiles_dir" ]; then
                  echo "Cloning dotfiles from github..."
                  ${pkgs.git}/bin/git clone git@github.com:2chevskaya/dotfiles.git "$dotfiles_dir"
                  echo "cloning ended successfully"
                fi

                if [ -e "$HOME/.config/shojiwm" ]; then
                  echo "'$HOME/.config/shojiwm' already exists, so it will be rename to '$HOME/.config/shojiwm.bak'"
                  mv "$HOME/.config/shojiwm" "$HOME/.config/shojiwm.bak"
                fi

                if [ -f "$HOME/dotfiles/stow/install.sh" ]; then
                  echo "Running dotfiles/stow/install.sh..."
                  cd "$HOME/dotfiles/"
                  bash stow/install.sh
                  echo "dotfiles intalled successfully"
                fi

                if [ ! -e "$HOME/.config/shojiwm/node_modules/shoji_wm"] && [ -e "$HOME/.config/shojiwm.bak/node_modules/shoji_wm" ]; then
                  mkdir -p "$HOME/.config/shojiwm/node_modules"
                  ln -sf "$(realpath "$HOME/.config/shojiwm.bak/node_modules/shoji_wm")" "$HOME/.config/shojiwm/node_modules/shoji_wm"
                fi
              '';
            };
          }

          shojiwm.nixosModules.default
          {
            programs.shojiwm = {
              enable = true;
              initConfig = {
                enable = true; # for node_modules
                users = [ "ananasik" ];
              };
            };
          }
        ];
      };
    };
}
