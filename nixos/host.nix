{...}: {
  imports = [
    ./hardware-configuration.nix

    ./modules/base/boot.nix
    ./modules/base/nix.nix
    ./modules/base/user.nix
    ./modules/base/home-manager.nix
    ./modules/base/impermanence.nix
    ./modules/base/network.nix
    ./modules/base/ssh.nix
    ./modules/base/bluetooth.nix
    ./modules/base/audio.nix
    ./modules/base/power.nix
    ./modules/base/docker.nix
    ./modules/base/tailscale.nix
    ./modules/base/warp.nix

    ./modules/desktop/umbriel
    ./modules/desktop/noctalia
    ./modules/desktop/greeter.nix
    ./modules/desktop/luciole.nix
    ./modules/desktop/keyring.nix
    ./modules/desktop/theme.nix
    ./modules/desktop/xdg.nix
    ./modules/desktop/graphics.nix

    ./modules/apps/zsh
    ./modules/apps/git.nix
    ./modules/apps/direnv.nix
    ./modules/apps/kitty.nix
    ./modules/apps/zen.nix
    ./modules/apps/chromium.nix
    ./modules/apps/vscodium
    ./modules/apps/claude.nix
    ./modules/apps/ollama.nix
    ./modules/apps/platformio.nix
    ./modules/apps/obs.nix
    ./modules/apps/gimp.nix
    ./modules/apps/bruno.nix
    ./modules/apps/databases.nix
    ./modules/apps/telegram.nix
    ./modules/apps/vesktop.nix
    ./modules/apps/anydesk.nix
    ./modules/apps/nuvio.nix
    ./modules/apps/utils.nix

    ./modules/gaming/steam.nix
    ./modules/gaming/performance.nix
    ./modules/gaming/lutris.nix
    ./modules/gaming/hydra.nix
    ./modules/gaming/sunshine.nix
    ./modules/gaming/flatpak.nix
    ./modules/gaming/xpadneo.nix
  ];

  networking.hostName = "nixos999";
  time.timeZone = "America/Sao_Paulo";
  system.stateVersion = "26.05";
}
