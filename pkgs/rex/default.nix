{
  lib,
  stdenvNoCC,
  fetchurl,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "rex";
  version = "1.0.2";

  # The disk image's name carries Sparkle's build number next to the version.
  build = "2522";

  src = fetchurl {
    url = "https://blob.superlogical.com/public/rex-app/preview-arm64/Rex-${finalAttrs.version}-${finalAttrs.build}.dmg";
    hash = "sha256-zwgoOQORv2MeWzYkrB+Oejk2p0EWSqjVutqROpzsNtQ=";
  };

  strictDeps = true;

  sourceRoot = ".";

  unpackPhase = ''
    runHook preUnpack

    mnt=$(mktemp -d)
    /usr/bin/hdiutil attach -readonly -nobrowse -mountpoint "$mnt" "$src"
    cp -r "$mnt/Rex.app" .
    /usr/bin/hdiutil detach "$mnt"

    runHook postUnpack
  '';

  dontConfigure = true;
  dontBuild = true;
  # Stripping or patching would break the Developer ID signature.
  dontFixup = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/Applications $out/bin
    cp -r Rex.app $out/Applications/
    ln -s "$out/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex" $out/bin/rex

    runHook postInstall
  '';

  passthru.updateScript = ./update.sh;

  meta = {
    description = "Terminal and multiplexer for local and remote sessions";
    homepage = "https://www.superlogical.com/rex";
    license = lib.licenses.unfree;
    sourceProvenance = with lib.sourceTypes; [binaryNativeCode];
    maintainers = with lib.maintainers; [];
    # The preview feed carries an arm64 image only.
    platforms = ["aarch64-darwin"];
    mainProgram = "rex";
  };
})
