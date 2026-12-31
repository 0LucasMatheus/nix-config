{
  inputs,
  pkgs,
  ...
}: {
  imports = [inputs.luciole.nixosModules.default];

  programs.luciole.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  environment.etc."xdg/menus/applications.menu".source = "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";

  environment.persistence."/persist".users.lunomeu = {
    directories = [".config/luciole"];
    files = [".local/share/user-places.xbel"];
  };
}
