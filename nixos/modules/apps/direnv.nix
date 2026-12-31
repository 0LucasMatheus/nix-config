{pkgs, ...}: {
  home-manager.users.lunomeu = {
    programs.direnv = {
      enable = true;
      nix-direnv.enable = true;
    };

    home.packages = [pkgs.devenv];
  };
}
