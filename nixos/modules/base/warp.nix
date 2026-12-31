{pkgs, ...}: {
  services.cloudflare-warp.enable = true;
  environment.systemPackages = [pkgs.cloudflare-warp];

  environment.persistence."/persist".directories = ["/var/lib/cloudflare-warp"];
}
