{pkgs, ...}: {
  home-manager.users.lunomeu = {
    programs.git = {
      enable = true;
      settings.user.name = "0LucasMatheus";
      settings.user.email = "lucasmatheus5305@gmail.com";
    };

    home.packages = [pkgs.gh];
  };
}
