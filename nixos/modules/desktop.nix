{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    brightnessctl
    cartoonish-bold-cursor
    kdePackages.breeze
    kdePackages.qtsvg
    cloudflare-warp
  ];

  environment.etc."xdg/menus/applications.menu".source = "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";
  services.udev.packages = with pkgs; [brightnessctl platformio-core.udev];

  programs.luciole.enable = true;

  programs.umbriel.enable = true;

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  services.gnome.gnome-keyring.enable = true;

  ## inicializador de sessao
  services.displayManager.defaultSession = "umbriel";

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      session.default = "umbriel";
      cursor = {
        theme = "Cartoonish-Bold";
        size = 24;
        path = "${pkgs.cartoonish-bold-cursor}/share/icons";
      };
      keyboard = {
        layout = "br";
        variant = "abnt2";
      };
    };
  };

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
    ];
  };
}
