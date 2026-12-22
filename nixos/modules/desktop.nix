{
  inputs,
  pkgs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    brightnessctl
    kdePackages.breeze
    kdePackages.qtsvg
    cloudflare-warp
  ];

  environment.etc."xdg/menus/applications.menu".source = "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";
  services.udev.packages = with pkgs; [brightnessctl platformio-core.udev];

  programs.luciole.enable = true;

  programs.niri = {
    enable = true;
    package = inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.niri-unstable;
  };
  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  # o niri-flake liga um agent de polkit generico (KDE) por padrao;
  # desliga pra deixar o agent personalizado do noctalia registrar sozinho
  systemd.user.services.niri-flake-polkit.enable = false;

  ## inicializador de sessao
  programs.noctalia-greeter = {
    enable = true;
    settings = {
      session.default = "niri";
      cursor = {
        theme = "breeze_cursors";
        size = 24;
        path = "${pkgs.kdePackages.breeze}/share/icons";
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
