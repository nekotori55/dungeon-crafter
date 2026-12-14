{
  stdenv,
  qt6,
  cmake,
}:

stdenv.mkDerivation {
  pname = "dungeon-crafter-app";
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

  installPhase = ''
    mkdir -p $out/bin
    cp -r * $out/bin/
    # mv $out/bin/dungeon-crafter-app $out/bin/dungeon-crafter
    chmod +x $out/bin/dungeon-crafter-app
    # mv $out/bin/dungeon-crafter-app-wrapped $out/bin/dungeon-crafter-wrapped
  '';
}
