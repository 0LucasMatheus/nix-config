{pkgs, ...}: {
  home-manager.users.lunomeu.home.packages = [
    pkgs.beekeeper-studio
    pkgs.dbeaver-bin
  ];

  environment.persistence."/persist".users.lunomeu.directories = [
    ".config/beekeeper-studio"
    ".local/share/DBeaverData"
  ];
}
