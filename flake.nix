{
  description = "Description for the project";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    crossdeployqt = {
      url = "github:nekotori55/crossdeployqt-updated";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    winoverlay = {
      url = "github:nekotori55/windows-crosscompile-qt6-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
      ];
      perSystem =
        {
          self',
          inputs',
          pkgs,
          system,
          ...
        }:
        let
          src = ./.;
          cmakelists-path = src + /CMakeLists.txt;
          cmakeLists = builtins.readFile cmakelists-path;
          version = builtins.elemAt (builtins.match ".*project\\([^ ]+ VERSION ([0-9.]+).*" cmakeLists) 0;

          mingw = (import inputs.nixpkgs) {
            localSystem = system;
            crossSystem = {
              config = "x86_64-w64-mingw32";
              libc = "ucrt";
            };

            crossOverlays = [
              inputs.winoverlay.overlays.default
            ];
          };
        in
        {
          packages.default = pkgs.qt6Packages.callPackage ./nix/package.nix {
            inherit version;
          };

          packages.windows = mingw.qt6Packages.callPackage ./nix/package.nix {
            inherit version;
          };

          packages.windows-contained =
            mingw.runCommand "dungeon-crafter.exe"
              {
                nativeBuildInputs = [
                  inputs'.crossdeployqt.packages.default
                ];
              }
              ''
                mkdir -p $out/bin
                crossdeployqt --bin ${self'.packages.windows}/bin/dungeon-crafter.exe --out $out/bin --qml-root ${src}
              '';

          packages.windows-zip =
            mingw.runCommand "dungeon-crafter-windows.zip"
              {
                nativeBuildInputs = [
                  pkgs.zip
                  self'.packages.windows-contained
                ];
              }
              ''
                cd  ${self'.packages.windows-contained}/bin/
                zip -r "$out" .
              '';

          devShells.default = pkgs.mkShell {
            packages = with pkgs; [
              qtcreator
              clang-tools
            ];

            inputsFrom = [ self'.packages.default ];

            nativeBuildInputs = with pkgs; [
              gdb
            ];

            shellHook = ''
              export QML_IMPORT_PATH="${pkgs.qt6.qtdeclarative}/lib/qt-6/qml"
              export QML2_IMPORT_PATH="${pkgs.qt6.qtdeclarative}/lib/qt-6/qml"
            '';
          };

          devShells.windows = mingw.mkShell {
            packages = [
              inputs'.crossdeployqt.packages.default
            ];
            inputsFrom = [ self'.packages.windows ];
          };
        };
    };
}
