{pkgs, ...}: {
  services.udev.packages = [pkgs.platformio-core.udev];

  users.users.lunomeu.extraGroups = ["dialout"];

  environment.persistence."/persist".users.lunomeu.directories = [".platformio"];
}
