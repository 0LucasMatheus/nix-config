{...}: {
  services.sunshine = {
    enable = true;
    autoStart = false;
    capSysAdmin = true;
    openFirewall = true;
  };

  environment.persistence."/persist".users.lunomeu.directories = [".config/sunshine"];
}
