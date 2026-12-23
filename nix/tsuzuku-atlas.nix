# Tsuzuku Atlas from its AppImage. The version, address and hash come from atlas.json, which is
# written anew with every Atlas release, so nothing here needs editing.
{ lib, appimageTools, fetchurl }:
let
  release = lib.importJSON ./atlas.json;
  pname = "tsuzuku-atlas";
  inherit (release) version;
  src = fetchurl { inherit (release.files.appimage) url hash; };
  contents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm444 ${contents}/tsuzuku-atlas.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/tsuzuku-atlas.desktop --replace-fail 'Exec=AppRun' 'Exec=tsuzuku-atlas'
    cp -r ${contents}/usr/share/icons $out/share
  '';

  meta = {
    description = "Tsuzuku Atlas, anime on your computer";
    homepage = "https://github.com/Syha-01/Tsuzuku";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
