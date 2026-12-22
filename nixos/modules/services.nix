{lib, ...}: {
  networking.networkmanager.enable = true;
  hardware.bluetooth = {
    enable = true;
    settings.General = {
      FastConnectable = true;
      JustWorksRepairing = "always";
      Privacy = "device";
    };
  };
  services.blueman.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  services.cloudflare-warp.enable = true;

  virtualisation.docker.enable = true;

  services.openssh.enable = false;

  services.tailscale.enable = true;
  networking.firewall.trustedInterfaces = ["tailscale0"];

  # mosquitto do camus
  networking.firewall.allowedTCPPorts = [1883];

  services.udisks2.enable = true;
  services.gvfs.enable = true;

  services.ollama = {
    enable = true;
    user = "ollama";
    group = "ollama";
  };
  systemd.services.ollama.serviceConfig.DynamicUser = lib.mkForce false;

  services.logind.settings.Login = {
    HandlePowerKey = "ignore";
    HandlePowerKeyLongPress = "poweroff";
  };
}
