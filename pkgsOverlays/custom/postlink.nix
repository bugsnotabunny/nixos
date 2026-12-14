{
  lib,
  stdenv,
  dpkg,
  autoPatchelfHook,
  makeWrapper,
  makeDesktopItem,
  copyDesktopItems,
  requireFile,
  # Runtime dependencies
  alsa-lib,
  at-spi2-atk,
  cairo,
  cups,
  dbus,
  expat,
  fontconfig,
  freetype,
  gdk-pixbuf,
  glib,
  gtk3,
  libGL,
  libxkbcommon,
  udev,
  nspr,
  nss,
  pango,
  wayland,
  zlib,
  libx11,
  libxext,
  libxi,
  libxrender,
  libxtst,
  libxxf86vm,
}:
let
  runtimeLibs = lib.makeLibraryPath [
    alsa-lib
    cairo
    fontconfig
    freetype
    gdk-pixbuf
    glib
    udev
    gtk3
    libGL
    libxkbcommon
    pango
    wayland
    libx11
    libxext
    libxi
    libxrender
    libxtst
    libxxf86vm
  ];
in
stdenv.mkDerivation rec {
  pname = "postlink";
  version = "2026.6.2899-1";

  src = requireFile {
    name = "postlink_${version}_amd64.deb";
    message = "Please add postlink archive manually";
    hash = "sha256-Ut4Q1MBxbnoSk046nsm7UgvdGEwN1I1P3iuFhmV72JA=";
  };

  nativeBuildInputs = [
    dpkg
    autoPatchelfHook
    makeWrapper
    copyDesktopItems
  ];

  buildInputs = [
    stdenv.cc.cc.lib
    alsa-lib
    at-spi2-atk
    cairo
    cups
    udev
    dbus
    expat
    fontconfig
    freetype
    gdk-pixbuf
    glib
    gtk3
    libGL
    libxkbcommon
    nspr
    nss
    pango
    wayland
    zlib
    libx11
    libxext
    libxi
    libxrender
    libxtst
    libxxf86vm
  ];

  desktopItems = [
    (makeDesktopItem {
      name = "postlink";
      exec = "postlink %U";
      icon = "postlink";
      desktopName = "PostLink";
      comment = "PostLink Messenger";
      categories = [
        "Network"
        "InstantMessaging"
      ];
    })
  ];

  unpackPhase = ''
    dpkg-deb -x $src .
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/opt $out/bin $out/share/pixmaps
    cp -r opt/postlink $out/opt/postlink

    # Install icon
    ln -s $out/opt/postlink/lib/PostLink.png $out/share/pixmaps/postlink.png

    # Wrap binary so dlopen finds GUI/OpenGL/X11 libraries
    makeWrapper $out/opt/postlink/bin/PostLink $out/bin/postlink \
      --prefix LD_LIBRARY_PATH : "${runtimeLibs}"

    runHook postInstall
  '';

  autoPatchelfIgnoreMissingDeps = [
    "libasound.so.2"
    "libjawt.so"
  ];

  meta = {
    description = "PostLink Messenger";
    platforms = [ "x86_64-linux" ];
    mainProgram = "postlink";
  };
}
