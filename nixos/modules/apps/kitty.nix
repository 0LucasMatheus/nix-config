{pkgs, ...}: {
  home-manager.users.lunomeu = {
    programs.kitty = {
      enable = true;
      settings = {
        shell = "${pkgs.zsh}/bin/zsh";
        font_family = "DepartureMono Nerd Font";
        font_size = "16";
        background_opacity = "0.85";
      };
      extraConfig = ''
        globinclude themes/noctalia.conf
      '';
    };

    xdg.terminal-exec = {
      enable = true;
      settings.default = ["kitty.desktop"];
    };
  };
}
