{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: let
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
  imports = [
    inputs.zen-browser.homeModules.twilight
    inputs.noctalia.homeModules.default
  ];

  home = {
    username = "lunomeu";
    homeDirectory = "/home/lunomeu";
  };

  programs.home-manager.enable = true;
  programs.git = {
    enable = true;
    userName = "0LucasMatheus";
    userEmail = "lucasmatheus5305@gmail.com";
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  services.ssh-agent.enable = true;

  programs.zsh = import ./zsh {inherit pkgs lib;};

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    icons = "auto";
  };

  programs.bat.enable = true;

  xdg.terminal-exec = {
    enable = true;
    settings.default = ["kitty.desktop"];
  };

  xdg.mimeApps = let
    browser = "zen-twilight.desktop";
    image = "imv.desktop";
    video = "mpv.desktop";
    filemanager = "org.gnome.Nautilus.desktop";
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

  xdg.desktopEntries.wl-mirror = {
    name = "wl-mirror";
    comment = "Espelha uma saída wayland para uma janela";
    settings.Keywords = "Espelho;Saida;Mirror;";
    type = "Application";
    icon = "utilities-terminal";
    exec = "bash -c \"wl-mirror \\$(niri msg outputs | grep '^Output' | cut -d'(' -f 2 | cut -d')' -f 1 | fuzzel --dmenu)\"";
  };

  gtk = {
    enable = true;
    font.name = "DepartureMono Nerd Font";
    font.size = 14;
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    # Desativa o "colar" do clique do meio (primary selection paste)
    gtk3.extraConfig.gtk-enable-primary-paste = false;
    gtk4.extraConfig.gtk-enable-primary-paste = false;
  };

  programs.kitty = {
    enable = true;
    settings = {
      shell = "${pkgs.zsh}/bin/zsh";
      font_family = "DepartureMono Nerd Font";
      font_size = "16";
      background_opacity = "0.85";
    };
    extraConfig = ''
      include themes/noctalia.conf
    '';
  };

  programs.vscodium = {
    enable = true;
    profiles.default.extensions = [
      pkgs.vscode-marketplace.continue.continue
    ];
  };

  programs.zen-browser = {
    enable = true;
    setAsDefaultBrowser = true;
    profiles.default.settings = {
      "browser.startup.page" = 1;
      "browser.sessionstore.resume_from_crash" = false;
      # Clique do meio deixa de colar a primary selection (mantém autoscroll/pan)
      "middlemouse.paste" = false;
    };
  };

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
    settings = ./noctalia/settings.toml;
  };

  home.packages = with pkgs; [
    nemo
    scrcpy
    android-tools
    jq
    gh
    beekeeper-studio
    dbeaver-bin
    gimp-with-plugins
    gifski
    awww
    riseup-vpn
    chromium
    onlyoffice-desktopeditors
    vesktop
    telegram-desktop
    overskride
    obs-studio
    hyprpicker
    btop
    nano
    nautilus
    papirus-icon-theme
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
    nerd-fonts.meslo-lg
    nerd-fonts._0xproto
    nerd-fonts.departure-mono
    fastfetch
    krabby
    devenv
    anydesk
    fuzzel
    unstable.claude-code
    wl-clipboard
    xwayland-satellite
    grim
    slurp
    satty
    bruno
    wl-mirror
    qbittorrent
    shotcut
    easyeffects
  ];

  home.pointerCursor = {
    package = pkgs.cartoonish-bold-cursor;
    name = "Cartoonish-Bold";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  xdg.configFile."niri/config.kdl".source = ./niri/config.kdl;


  xdg.configFile."noctalia-hooks/vscode-vibrancy.sh".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix/home-manager/noctalia/vscode-vibrancy.sh";
  xdg.configFile."noctalia-hooks/vscode-vibrancy.tmpl".source = ./noctalia/vscode-vibrancy.tmpl;
  xdg.configFile."noctalia-hooks/vibrancy-transparent.css".source = ./noctalia/vibrancy-transparent.css;

  home.file.".p10k.zsh".source = ./zsh/p10k.zsh;

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
  };

  xdg.configFile."gtk-3.0/bookmarks".text = gtkBookmarks;
  xdg.configFile."gtk-4.0/bookmarks".text = gtkBookmarks;

  home.stateVersion = "26.05";
}
