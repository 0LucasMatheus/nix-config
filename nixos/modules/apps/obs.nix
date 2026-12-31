{pkgs, ...}: {
  home-manager.users.lunomeu.home.packages = [pkgs.obs-studio];

  environment.persistence."/persist".users.lunomeu.directories = [".config/obs-studio"];
}
