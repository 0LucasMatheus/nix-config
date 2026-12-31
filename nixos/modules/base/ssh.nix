{...}: {
  services.openssh.enable = false;

  home-manager.users.lunomeu.services.ssh-agent.enable = true;

  environment.persistence."/persist".users.lunomeu.directories = [
    {
      directory = ".ssh";
      mode = "0700";
    }
  ];
}
