{pkgs, ...}: {
  environment.systemPackages = [pkgs.nuvio];

  environment.persistence."/persist".users.lunomeu.directories = [".config/nuvio"];
}
