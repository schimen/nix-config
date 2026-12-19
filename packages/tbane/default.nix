{ coreutils, fetchFromGitHub, gawk, lib, makeWrapper, sshuttle, stdenv }:
stdenv.mkDerivation rec {
  pname = "tbane";
  version = "latest";
  src = fetchFromGitHub {
    owner = "CameronLP";
    repo = "t-bane";
    rev = "cab22837127b6cd0ea332c723a99b899e4d26a91";
    sha256 = "sha256-A6inHU8vNwsnwm+3+dNjgIo7PieGWXLrTlEhFh3duCc=";
  };
  dontUnpack = true;
  dontBuild = true;
  nativeBuildInputs = [ makeWrapper ];
  installPhase = ''
    runHook preInstall
    install -Dm755 ${src}/tbane $out/bin/tbane
    runHook postInstall
  '';

  postFixup = ''
    wrapProgram $out/bin/tbane \
      --prefix PATH : ${lib.makeBinPath [ coreutils gawk sshuttle ]}
  '';

  meta = {
    description = "Tunnel to NTNU campus network using sshuttle";
    homepage = "https://github.com/CameronLP/t-bane";
    license = lib.licenses.gpl3Plus;
    mainProgram = "tbane";
    platforms = lib.platforms.unix;
  };
}
