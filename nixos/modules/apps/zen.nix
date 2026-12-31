{inputs, ...}: {
  home-manager.users.lunomeu = {
    imports = [inputs.zen-browser.homeModules.twilight];

    programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;
      profiles.default.settings = {
        "browser.startup.page" = 1;
        "browser.sessionstore.resume_from_crash" = false;
        "middlemouse.paste" = false;
      };
    };
  };

  environment.persistence."/persist".users.lunomeu.directories = [".zen"];
}
