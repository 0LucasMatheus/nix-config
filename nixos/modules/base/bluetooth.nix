{pkgs, ...}: {
  hardware.bluetooth = {
    enable = true;
    settings.General = {
      FastConnectable = true;
      JustWorksRepairing = "always";
      Privacy = "device";
    };
  };
  services.blueman.enable = true;

  home-manager.users.lunomeu.home.packages = [pkgs.overskride];

  environment.persistence."/persist".directories = ["/var/lib/bluetooth"];
}
