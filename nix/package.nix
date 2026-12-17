{
  stdenv,
  qt6,
  cmake,
  version,
  lib,
  pkgs,
  zip,
}:
let
  pver = version;
  ext = stdenv.hostPlatform.extensions.executable;
in
stdenv.mkDerivation rec {
  pname = "dungeon-crafter";
  version = pver;
  src = ./..;

  strictDeps = true;

  buildInputs = [
    qt6.qtbase
    qt6.qtdeclarative
  ];

  nativeBuildInputs = [
    cmake
    qt6.wrapQtAppsHook
  ];

  cmakeFlags =
    let
      build_tests = if doCheck then "ON" else "OFF";

      isCross = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;

      cross-build-flags = lib.optionals isCross (
        [ "-DQT_HOST_PATH=${pkgs.pkgsBuildBuild.qt6.qtbase}" ]
        ++ [
          (
            "-DQT_ADDITIONAL_HOST_PACKAGES_PREFIX_PATH="
            + lib.concatStringsSep ";" (
              map (m: "${pkgs.pkgsBuildBuild.qt6.${m}}") [
                "qtbase"
                "qtdeclarative"
                "qtshadertools"
                "qtsvg"
              ]
            )
          )
        ]
      );
    in
    [
      "-DBUILD_TESTING=${build_tests}"
    ]
    ++ cross-build-flags;

  # Manual wrapping
  dontWrapQtApps = true;

  installPhase = ''
    runHook preInstall

    cmake --install . --prefix $out
    ${
      if ext != ".exe" then
        ''
          mv "$out/bin/dungeon-crafter-app${ext}" "$out/bin/dungeon-crafter-unwrapped${ext}"
          makeQtWrapper "$out/bin/dungeon-crafter-unwrapped${ext}" "$out/bin/dungeon-crafter${ext}"
        ''
      else
        ''
          mv "$out/bin/dungeon-crafter-app${ext}" "$out/bin/dungeon-crafter${ext}"
        ''
    }

    runHook postInstall
  '';

  # Tests
  doCheck = true;

  preCheck = ''
    export QT_QPA_PLATFORM=offscreen
  '';

  meta.mainProgram = "dungeon-crafter${ext}";
}
