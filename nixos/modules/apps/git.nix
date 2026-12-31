{pkgs, ...}: {
  home-manager.users.lunomeu = {
    programs.git = {
      enable = true;
      userName = "0LucasMatheus";
      userEmail = "lucasmatheus5305@gmail.com";
    };

    home.packages = [pkgs.gh];
  };
}
