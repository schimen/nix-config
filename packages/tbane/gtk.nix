{ gobject-introspection, gtk4, lib, libadwaita, polkit, procps, python3, stdenv, tbane, wrapGAppsHook4 }:
let
  pythonEnv = python3.withPackages (ps: [ ps.pygobject3 ]);
in
stdenv.mkDerivation rec {
  pname = "tbane-gtk";
  inherit (tbane) version src;
  dontUnpack = true;
  dontBuild = true;
  nativeBuildInputs = [ wrapGAppsHook4 gobject-introspection ];
  buildInputs = [ pythonEnv gtk4 libadwaita tbane ];

  installPhase = ''
    runHook preInstall

    install -Dm755 ${src}/gui/tbane-gtk $out/bin/tbane-gtk

    install -Dm644 ${src}/gui/io.github.cameronlp.tbane.svg \
      -t $out/share/icons/hicolor/scalable/apps
    install -Dm644 ${src}/gui/io.github.cameronlp.tbane*-symbolic.svg \
      -t $out/share/icons/hicolor/symbolic/apps
    install -Dm644 ${src}/gui/io.github.cameronlp.tbane.desktop \
      -t $out/share/applications

    mkdir -p $out/share/polkit-1/actions
    sed "s|/usr/local/bin/tbane|${tbane}/bin/tbane|" \
      ${src}/gui/io.github.cameronlp.tbane.policy \
      > $out/share/polkit-1/actions/io.github.cameronlp.tbane.policy

    runHook postInstall
  '';

  preFixup = ''
    gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ tbane procps ]})
  '';

  meta = {
    description = "GUI for tbane";
    homepage = "https://github.com/CameronLP/t-bane";
    license = lib.licenses.gpl3Plus;
    mainProgram = "tbane-gtk";
    platforms = lib.intersectLists gtk4.meta.platforms
      (lib.intersectLists libadwaita.meta.platforms polkit.meta.platforms);
  };
}

