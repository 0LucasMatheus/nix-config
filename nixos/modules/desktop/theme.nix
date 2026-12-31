{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    cartoonish-bold-cursor
    kdePackages.breeze
    kdePackages.qtsvg
  ];

  home-manager.users.lunomeu = {
    gtk = {
      enable = true;
      font.name = "DepartureMono Nerd Font";
      font.size = 14;
      iconTheme = {
        name = "Papirus-Dark";
        package = pkgs.papirus-icon-theme;
      };
      gtk3.extraConfig.gtk-enable-primary-paste = false;
      gtk4.extraConfig.gtk-enable-primary-paste = false;
    };

    home.pointerCursor = {
      enable = true;
      package = pkgs.cartoonish-bold-cursor;
      name = "Cartoonish-Bold";
      size = 24;
      gtk.enable = true;
      x11.enable = true;
    };

    home.packages = with pkgs; [
      papirus-icon-theme
      nerd-fonts.meslo-lg
      nerd-fonts._0xproto
      nerd-fonts.departure-mono
    ];
  };
}
