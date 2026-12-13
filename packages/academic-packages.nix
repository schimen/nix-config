pkgs: unstable:
let
  tbane = (pkgs.callPackage ./tbane/default.nix {});
in
  with pkgs; [
    # Networking
    geteduroam
    tbane

    # Writing
    tex-fmt
    texliveFull
    zotero

    # Maps
    googleearth-pro
    qgis
  ]

