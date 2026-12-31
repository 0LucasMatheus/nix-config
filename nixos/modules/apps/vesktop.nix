{pkgs, ...}: {
  home-manager.users.lunomeu.home.packages = [pkgs.vesktop];

  environment.persistence."/persist".users.lunomeu.directories = [".config/vesktop"];
}
