{
  description = "Description for the project";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        # To import an internal flake module: ./other.nix
        # To import an external flake module:
        #   1. Add foo to inputs
        #   2. Add foo as a parameter to the outputs function
        #   3. Add here: foo.flakeModule

      ];
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];
      perSystem =
        {
          config,
          self',
          inputs',
          pkgs,
          system,
          ...
        }:
        {
          # Per-system attributes can be defined here. The self' and inputs'
          # module parameters provide easy access to attributes of the same
          # system.

          packages.default = pkgs.qt6Packages.callPackage ./package.nix { };

          devShells.default = pkgs.mkShell {
            packages = with pkgs; [
              qtcreator
            ];

            inputsFrom = [ self'.packages.default ];

            nativeBuildInputs = with pkgs; [
              gdb
            ];

            # shellHook = ''
            #   #   echo "Entering Qt6 development environment"

            #   #   # Set up Qt6 library paths for linking
            #     export QT_PLUGIN_PATH="${pkgs.qt6.qtbase}/lib/qt-6/plugins"
            #     export QML_IMPORT_PATH="${pkgs.qt6.qtdeclarative}/lib/qt-6/qml"
            #   #   export QT_QPA_PLATFORM_PLUGIN_PATH="''${qt-env}/lib/qt-6/plugins/platforms"

            #   #   # Additional Qt6 library paths
            #     # export PKG_CONFIG_PATH="''${qt-env}/lib/pkgconfig:$PKG_CONFIG_PATH"
            #     export QT_QPA_PLATFORM=wayland

            #   #   bashdir=$(mktemp -d)
            #   #   makeWrapper "$(type -p bash)" "$bashdir/bash" "''${qtWrapperArgs[@]}"
            #   #   exec "$bashdir/bash"
            # '';
          };
        };
      flake = {
        # The usual flake attributes can be defined here, including system-
        # agnostic ones like nixosModule and system-enumerating ones, although
        # those are more easily expressed in perSystem.
      };
    };
}
