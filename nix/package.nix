{
  lib,
  stdenv,
  cmake,
  pkg-config,
  obs-studio,
  libdrm,
}:
let
  fs = lib.fileset;
in
stdenv.mkDerivation {
  pname = "obs-kmscap";
  version = (lib.importJSON ../buildspec.json).version;

  src = fs.toSource {
    root = ../.;
    fileset = fs.unions [
      ../CMakeLists.txt
      ../buildspec.json
      ../cmake
      ../data
      ../src
    ];
  };

  nativeBuildInputs = [
    cmake
    pkg-config
  ];

  buildInputs = [
    obs-studio
    libdrm
  ];

  meta = {
    description = "Zero-copy KMS/DRM screen capture plugin for OBS Studio";
    homepage = "https://github.com/fxzzi/obs-kmscap";
    license = lib.licenses.gpl2Plus;
    mainProgram = "obs-kmscap-helper";
    platforms = lib.platforms.linux;
  };
}
