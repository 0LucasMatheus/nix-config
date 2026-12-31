{inputs, ...}: {
  nixpkgs = {
    overlays = [
      (final: _prev: import ../../../pkgs final)
      (final: _prev: {
        unstable = import inputs.nixpkgs-unstable {
          system = final.stdenv.hostPlatform.system;
          config.allowUnfree = true;
        };
      })
      (final: _prev: {
        vscode-marketplace =
          inputs.nix-vscode-extensions.extensions.${final.stdenv.hostPlatform.system}.vscode-marketplace;
      })
    ];
    config.allowUnfree = true;
  };

  nix = {
    settings = {
      experimental-features = ["nix-command" "flakes"];
      flake-registry = "";
      extra-substituters = ["https://noctalia.cachix.org"];
      extra-trusted-public-keys = ["noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="];
    };
    channel.enable = false;
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
  };

  programs.nix-ld.enable = true;
}
