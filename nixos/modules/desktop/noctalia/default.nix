{inputs, ...}: {
  imports = [inputs.noctalia.nixosModules.default];

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  home-manager.users.lunomeu = {config, ...}: {
    imports = [inputs.noctalia.homeModules.default];

    programs.noctalia = {
      enable = true;
      systemd.enable = true;
    };

    xdg.stateFile."noctalia/settings.toml" = {
      force = true;
      source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix/nixos/modules/desktop/noctalia/settings.toml";
    };
  };

  environment.persistence."/persist".users.lunomeu.directories = [".local/state/noctalia"];
}
