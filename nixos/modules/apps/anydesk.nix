{pkgs, ...}: {
  home-manager.users.lunomeu.home.packages = [pkgs.anydesk];

  environment.persistence."/persist".users.lunomeu.directories = [".anydesk"];
}
