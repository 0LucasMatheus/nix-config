{...}: {
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.efi.efiSysMountPoint = "/boot";

  boot.kernelParams = ["systemd.gpt_auto=0" "rd.systemd.gpt_auto=0"];

  swapDevices = [
    {
      device = "/persist/swapfile";
      size = 16 * 1024;
    }
  ];
}
