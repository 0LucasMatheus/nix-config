{pkgs, ...}: {
  environment.systemPackages = [pkgs.lutris];

  environment.persistence."/persist".users.lunomeu.directories = [
    ".local/share/lutris"
    ".config/lutris"
    ".local/share/umu"
  ];
}
