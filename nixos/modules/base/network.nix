{...}: {
  networking.networkmanager.enable = true;
  networking.firewall.allowedTCPPorts = [1883];

  users.users.lunomeu.extraGroups = ["networkmanager"];

  environment.persistence."/persist".directories = [
    "/etc/NetworkManager/system-connections"
  ];
}
