{...}: {
  home-manager.users.lunomeu = {config, ...}: let
    gtkBookmarks = ''
      file://${config.home.homeDirectory}/Documents Documents
      file://${config.home.homeDirectory}/Downloads Downloads
      file://${config.home.homeDirectory}/Pictures Pictures
      file://${config.home.homeDirectory}/Music Music
      file://${config.home.homeDirectory}/Videos Videos
      file://${config.home.homeDirectory}/Templates Templates
      file://${config.home.homeDirectory}/Projects Projects
    '';
  in {
    xdg.mimeApps = let
      browser = "zen-twilight.desktop";
      image = "imv.desktop";
      video = "mpv.desktop";
      filemanager = "dev.noctalia.luciole.desktop";
    in {
      enable = true;
      defaultApplications = {
        "x-scheme-handler/http" = browser;
        "x-scheme-handler/https" = browser;
        "x-scheme-handler/chrome" = browser;
        "text/html" = browser;
        "application/xhtml+xml" = browser;
        "application/x-extension-htm" = browser;
        "application/x-extension-html" = browser;
        "application/x-extension-shtml" = browser;
        "application/x-extension-xhtml" = browser;
        "application/x-extension-xht" = browser;

        "image/png" = image;
        "image/jpeg" = image;
        "image/gif" = image;
        "image/webp" = image;
        "image/bmp" = image;
        "image/tiff" = image;
        "image/svg+xml" = image;
        "image/heif" = image;
        "image/avif" = image;
        "image/jxl" = image;

        "video/mp4" = video;
        "video/x-matroska" = video;
        "video/webm" = video;
        "video/quicktime" = video;
        "video/x-msvideo" = video;

        "inode/directory" = filemanager;
      };
    };

    xdg.userDirs = {
      enable = true;
      createDirectories = true;
    };

    xdg.configFile."gtk-3.0/bookmarks".text = gtkBookmarks;
    xdg.configFile."gtk-4.0/bookmarks".text = gtkBookmarks;
  };
}
