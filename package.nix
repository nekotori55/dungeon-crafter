{
  stdenv,
  qt6,
  cmake,
}:

stdenv.mkDerivation {
  pname = "dungeon-crafter";
  version = "1.0";

  buildInputs = [
    qt6.qtbase
    qt6.qtdeclarative
  ];

  nativeBuildInputs = [
    cmake
    qt6.wrapQtAppsHook
  ];

  src = ./.;

  strictDeps = true;

  # Manual wrapping
  dontWrapQtApps = true;

  installPhase = ''
    runHook preInstall

    install -Dm755 dungeon-crafter-app -t "$out/share/dungeon-crafter"

    makeQtWrapper "$out/share/dungeon-crafter/dungeon-crafter-app" "$out/bin/dungeon-crafter"

    runHook postInstall
  '';
}
