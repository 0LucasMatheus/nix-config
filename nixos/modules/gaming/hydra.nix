{pkgs, ...}: {
  environment.systemPackages = [pkgs.unstable.hydralauncher];

  environment.persistence."/persist".users.lunomeu.directories = [".config/hydralauncher"];
}
