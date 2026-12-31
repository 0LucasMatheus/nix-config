{pkgs, ...}: {
  home-manager.users.lunomeu.home.packages = [pkgs.gimp-with-plugins];

  environment.persistence."/persist".users.lunomeu.directories = [".config/GIMP"];
}
