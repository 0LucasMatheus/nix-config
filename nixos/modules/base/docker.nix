{...}: {
  virtualisation.docker.enable = true;

  users.users.lunomeu.extraGroups = ["docker"];

  environment.persistence."/persist".directories = ["/var/lib/docker"];
}
