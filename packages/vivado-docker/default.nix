{ pkgs, stdenv, bash, docker, xhost, xterm }:
let
  vivadoRunScript = pkgs.writers.writeBashBin "run-vivado-docker" ''
    ${xhost}/bin/xhost +SI:localuser:$(id -un)
    ${docker}/bin/docker run -ti --rm  \
      --user $(id -u):$(id -g) \
      -v "$HOME/:/home/hypso/" \
      -e "DISPLAY" \
      --net=host \
      --ipc=host \
      vivado:2023.1 \
      /opt/Xilinx/Vivado/2023.1/bin/vivado
  '';
  vivadoDesktopItem = pkgs.makeDesktopItem {
    name = "vivado-docker-desktop";
    desktopName = "Vivado in Docker";
    exec = "${xterm}/bin/xterm ${vivadoRunScript}/bin/run-vivado-docker";
  };
in
stdenv.mkDerivation rec {
  pname = "vivado-docker-desktop";
  version = "2023.1";
  phases = "installPhase";
  installPhase = ''
    mkdir -p $out/
    cp -r ${vivadoDesktopItem}/* $out/
  '';
  buildInputs = [ vivadoRunScript bash docker xhost xterm ];
}

