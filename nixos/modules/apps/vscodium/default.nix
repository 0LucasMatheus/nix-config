{pkgs, ...}: {
  home-manager.users.lunomeu = {config, ...}: {
    programs.vscodium = {
      enable = true;
      profiles.default.extensions = [
        pkgs.vscode-marketplace.continue.continue
      ];
    };

    xdg.configFile."noctalia-hooks/vscode-vibrancy.sh".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix/nixos/modules/apps/vscodium/vscode-vibrancy.sh";
    xdg.configFile."noctalia-hooks/vscode-vibrancy.tmpl".source = ./vscode-vibrancy.tmpl;
    xdg.configFile."noctalia-hooks/vibrancy-transparent.css".source = ./vibrancy-transparent.css;
  };

  environment.persistence."/persist".users.lunomeu = {
    directories = [
      ".config/VSCodium"
      ".vscode-oss"
      ".continue"
      ".local/share/vscode-vibrancy"
      ".config/vscode-vibrancy-continued"
    ];
    files = [".local/share/applications/code-vibrancy.desktop"];
  };
}
