{inputs, ...}: {
  imports = [inputs.home-manager.nixosModules.home-manager];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {inherit inputs;};
    users.lunomeu = {
      home = {
        username = "lunomeu";
        homeDirectory = "/home/lunomeu";
        stateVersion = "26.05";
      };
      programs.home-manager.enable = true;
    };
  };
}
