{lib, ...}: {
  services.ollama = {
    enable = true;
    user = "ollama";
    group = "ollama";
  };
  systemd.services.ollama.serviceConfig.DynamicUser = lib.mkForce false;

  environment.persistence."/persist".directories = [
    {
      directory = "/var/lib/ollama/models";
      user = "ollama";
      group = "ollama";
      mode = "0755";
    }
  ];
}
