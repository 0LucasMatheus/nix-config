{pkgs, ...}: {
  hardware.graphics = {
    enable = true;
    extraPackages = [pkgs.intel-media-driver];
  };

  environment.persistence."/persist".users.lunomeu.directories = [".cache/mesa_shader_cache"];
}
