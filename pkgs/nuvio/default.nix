{
  appimageTools,
  fetchurl,
}: let
  pname = "nuvio";
  version = "0.1.45-beta";
  src = fetchurl {
    url = "https://github.com/NuvioMedia/NuvioDesktop/releases/download/${version}/Nuvio-Linux-x86_64-${version}.AppImage";
    hash = "sha256-/O3Whkr2+6ZDdxrLjMFYf5A5+L94C1TNnGJpFI1LEmA=";
  };
  contents = appimageTools.extractType2 {inherit pname version src;};
in
  appimageTools.wrapType2 {
    inherit pname version src;
    extraPkgs = pkgs: with pkgs; [mpv-unwrapped sdl3.lib webkitgtk_4_1];
    extraInstallCommands = ''
      install -Dm444 ${contents}/Nuvio.desktop $out/share/applications/nuvio.desktop
      substituteInPlace $out/share/applications/nuvio.desktop --replace-fail 'Exec=AppRun' 'Exec=nuvio'
      install -Dm444 ${contents}/Nuvio.png $out/share/icons/hicolor/512x512/apps/Nuvio.png
    '';
  }
