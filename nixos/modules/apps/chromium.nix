{pkgs, ...}: {
  home-manager.users.lunomeu.home.packages = [pkgs.chromium];

  environment.persistence."/persist".users.lunomeu.directories = [
    ".config/chromium"
    ".cache/chromium"
    ".pki"
  ];
}
