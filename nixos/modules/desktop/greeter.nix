{
  inputs,
  pkgs,
  ...
}: {
  imports = [inputs.noctalia-greeter.nixosModules.default];

  services.displayManager.noctalia-greeter = {
    enable = true;
    settings = {
      session.default = "umbriel";
      cursor = {
        theme = "Cartoonish-Bold";
        size = 24;
        path = "${pkgs.cartoonish-bold-cursor}/share/icons";
      };
      keyboard = {
        layout = "br";
        variant = "abnt2";
      };
    };
  };

  environment.persistence."/persist".directories = [
    {
      directory = "/var/lib/noctalia-greeter";
      user = "greeter";
      group = "greeter";
      mode = "0750";
    }
  ];
}
