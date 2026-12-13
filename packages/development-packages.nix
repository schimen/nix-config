pkgs: unstable: 
let
  vivadoDocker = (pkgs.callPackage ./vivado-docker/default.nix {});
in
with pkgs; [
  # Python
  (python3.withPackages(ps: with ps; [
    aiofiles
    aiohttp
    beautifulsoup4
    cython
    geopandas
    gphoto2
    ipykernel
    ipympl
    jupyterlab
    matplotlib
    numpy
    opencv4
    openpyxl
    pandas
    psycopg2
    pyqt5
    pyqt6
    requests
    rasterio
    scikit-image
    scikit-learn
    scipy
    sympy
    tkinter
  ] ++ (import ./west-packages.nix ps)
  ))

  # Tools
  arp-scan
  claude-code
  direnv
  ffmpeg
  graphviz
  heroku
  jre8
  librsvg
  net-tools
  opencode
  p7zip
  pandoc
  plantuml
  postgresql
  socat
  unstable.vscode-fhs
  vim
  wireshark
  xhost
  zerotierone

  # Embedded
  arduino
  dtc
  openocd
  picocom
  pulseview
  rpi-imager

  # C/C++
  cmake
  clang
  clang-tools
  gcc
  gcc-arm-embedded
  gnumake
  ncurses
  ninja
  opencv
  readline
  spdlog

  # FPGA
  ghdl
  gtkwave
  nvc
  verilator
  vivadoDocker
]
