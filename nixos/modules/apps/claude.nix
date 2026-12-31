{pkgs, ...}: {
  home-manager.users.lunomeu.home.packages = [pkgs.unstable.claude-code];

  environment.persistence."/persist".users.lunomeu = {
    directories = [".claude"];
    files = [".claude.json"];
  };
}
