{...}: {
  services.tailscale.enable = true;
  networking.firewall.trustedInterfaces = ["tailscale0"];

  environment.persistence."/persist".directories = ["/var/lib/tailscale"];
}
