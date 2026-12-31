{pkgs, ...}: {
  home-manager.users.lunomeu.home.packages = [pkgs.telegram-desktop];

  environment.persistence."/persist".users.lunomeu.directories = [".local/share/TelegramDesktop"];
}
