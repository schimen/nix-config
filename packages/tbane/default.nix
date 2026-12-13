{ coreutils, fetchFromGitHub, gawk, lib, makeWrapper, sshuttle, stdenv}:
let
  repo = fetchFromGitHub {
    owner = "CameronLP";
    repo = "t-bane";
    rev = "176e58071ea17eeef69ecd0ab4145cb300406c66";
    sha256 = "sha256-mcrP6xQkJt7NBkig59qh/pKp5RbtXGyYKtYJHI6d0zs=";
  };
in
stdenv.mkDerivation rec {
  pname = "tbane";
  version = "latest";
  src = repo;
  phases = "installPhase fixupPhase";
  nativeBuildInputs = [ makeWrapper ];
  installPhase = ''
    mkdir -p $out/bin
    cp ${src}/tbane $out/bin/tbane
    chmod +x $out/bin/tbane
    wrapProgram $out/bin/tbane \
      --prefix PATH : ${lib.makeBinPath [ coreutils gawk sshuttle ]}
  '';
}
