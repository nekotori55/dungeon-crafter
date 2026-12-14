{
  stdenv,
  qt6,
  cmake,
  pkgs,
  ctestCheckHook,
}:

stdenv.mkDerivation rec {
  pname = "dungeon-crafter";
  version = "1.0";
  src = ./.;

  strictDeps = true;

  buildInputs = [
    qt6.qtbase
    qt6.qtdeclarative
  ];

  nativeBuildInputs = [
    cmake
    qt6.wrapQtAppsHook
  ];

  # cmakeBuildDir = "build";

  cmakeFlags =
    let
      build_tests = if doCheck then "ON" else "OFF";
    in
    [
      "-DBUILD_TESTING=${build_tests}"
    ];

  # Manual wrapping
  dontWrapQtApps = true;

  installPhase = ''
    runHook preInstall

    cmake --install . --prefix $out
    mv "$out/bin/dungeon-crafter-app" "$out/bin/dungeon-crafter-unwrapped"
    makeQtWrapper "$out/bin/dungeon-crafter-unwrapped" "$out/bin/dungeon-crafter"

    runHook postInstall
  '';

  # Tests
  doCheck = true;

  preCheck = ''
    export QT_QPA_PLATFORM=offscreen
  '';
}
