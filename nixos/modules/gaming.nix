{pkgs, ...}: {
  programs.steam.enable = true;

  programs.gamemode.enable = true;

  programs.gamescope.enable = true;

  services.flatpak.enable = true;

  environment.systemPackages = with pkgs; [
    lutris
    protonplus
    unstable.hydralauncher
  ];
}
