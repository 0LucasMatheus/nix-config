{...}: {
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  boot.kernelModules = ["ntsync"];
  services.udev.extraRules = ''
    KERNEL=="ntsync", MODE="0660", TAG+="uaccess"
  '';
}
