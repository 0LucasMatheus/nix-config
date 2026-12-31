{
  inputs,
  pkgs,
  ...
}: {
  imports = [inputs.umbriel.nixosModules.default];

  programs.umbriel.enable = true;
  services.displayManager.defaultSession = "umbriel";

  environment.systemPackages = [pkgs.brightnessctl];
  services.udev.packages = [pkgs.brightnessctl];

  home-manager.users.lunomeu = {config, ...}: {
    home.packages = with pkgs; [
      awww
      fuzzel
      wl-clipboard
      xwayland-satellite
      grim
      slurp
      satty
      hyprpicker
      wl-mirror
    ];

    xdg.configFile."umbriel/config.toml".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix/nixos/modules/desktop/umbriel/config.toml";
  };

  environment.persistence."/persist".users.lunomeu.directories = [".cache/awww"];
}
