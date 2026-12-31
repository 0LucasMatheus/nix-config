{pkgs, ...}: {
  home-manager.users.lunomeu.home.packages = with pkgs; [
    scrcpy
    android-tools
    jq
    gifski
    riseup-vpn
    onlyoffice-desktopeditors
    btop
    nano
    imv
    mpv
    ffmpeg
    ntfs3g
    poppler-utils
    j
    exiftool
    fd
    glib
    gnumake
    qbittorrent
    shotcut
  ];
}
