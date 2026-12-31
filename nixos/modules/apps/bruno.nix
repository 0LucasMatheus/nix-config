{pkgs, ...}: {
  home-manager.users.lunomeu.home.packages = [pkgs.bruno];

  environment.persistence."/persist".users.lunomeu.directories = [".config/bruno"];
}
