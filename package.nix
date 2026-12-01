{
  lib,
  stdenvNoCC,
  python3,
}:

let
  pythonEnv = python3.withPackages (ps: [ ps.i3ipc ]);
in
stdenvNoCC.mkDerivation {
  pname = "sway-smart-resize";
  version = "0.1.0";

  src = lib.fileset.toSource {
    root = ./.;
    fileset = ./sway-smart-resize;
  };

  buildInputs = [ pythonEnv ];

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 sway-smart-resize "$out/bin/sway-smart-resize"
    runHook postInstall
  '';

  meta = {
    description = "Resize the focused Sway window depending on its position in the layout";
    homepage = "https://github.com/loadedice/helpers-for-sway";
    license = lib.licenses.gpl3Plus;
    mainProgram = "sway-smart-resize";
    platforms = lib.platforms.linux;
  };
}
