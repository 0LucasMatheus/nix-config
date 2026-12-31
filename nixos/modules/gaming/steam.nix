{pkgs, ...}: {
  programs.steam.enable = true;
  environment.systemPackages = [pkgs.protonplus];

  environment.persistence."/persist".users.lunomeu.directories = [
    ".local/share/Steam"
    ".steam"
    ".config/unity3d"
    ".klei"
  ];
}
