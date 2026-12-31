{...}: {
  services.gnome.gnome-keyring.enable = true;

  environment.persistence."/persist".users.lunomeu.directories = [
    {
      directory = ".local/share/keyrings";
      mode = "0700";
    }
  ];
}
