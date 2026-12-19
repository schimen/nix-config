pkgs: unstable:
let
  tbane = (pkgs.callPackage ./tbane/default.nix {});
  tbane-gtk = (pkgs.callPackage ./tbane/gtk.nix { inherit tbane; });
in
  with pkgs; [
    # Networking
    geteduroam
    tbane-gtk

    # Writing
    tex-fmt
    texliveFull
    zotero

    # Maps
    googleearth-pro
    qgis
  ]

