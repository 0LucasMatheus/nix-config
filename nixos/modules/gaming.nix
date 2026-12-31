{pkgs, ...}: {
  programs.steam.enable = true;

  programs.gamemode.enable = true;

  programs.gamescope.enable = true;

  hardware.xpadneo.enable = true;

  services.flatpak.enable = true;

  services.sunshine = {
    enable = true;
    autoStart = false;
    capSysAdmin = true;
    openFirewall = true;
  };

  environment.systemPackages = with pkgs; [
    lutris
    protonplus
    unstable.hydralauncher
    nuvio
  ];
}
