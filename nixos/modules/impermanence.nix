{...}: {
  boot.initrd.systemd.enable = true;

  boot.initrd.systemd.services.rollback = {
    description = "Rollback btrfs @ para estado limpo";
    wantedBy = ["initrd.target"];
    after = ["systemd-cryptsetup@cryptroot.service"];
    before = ["sysroot.mount"];
    unitConfig.DefaultDependencies = "no";
    serviceConfig.Type = "oneshot";
    script = ''
      mkdir -p /btrfs_tmp
      mount /dev/mapper/cryptroot /btrfs_tmp

      delete_subvolume_recursively() {
          IFS=$'\n'
          for i in $(btrfs subvolume list -o "$1" | cut -f 9- -d ' '); do
              delete_subvolume_recursively "/btrfs_tmp/$i"
          done
          btrfs subvolume delete "$1"
      }

      for subvol in @; do
        if [[ -e "/btrfs_tmp/$subvol" ]]; then
            mkdir -p /btrfs_tmp/old_roots
            timestamp=$(date --date="@$(stat -c %Y "/btrfs_tmp/$subvol")" "+%Y-%m-%-d_%H:%M:%S")
            mv "/btrfs_tmp/$subvol" "/btrfs_tmp/old_roots/''${subvol}_''${timestamp}"
        fi
      done

      for i in $(find /btrfs_tmp/old_roots/ -maxdepth 1 -mtime +3 2>/dev/null); do
          delete_subvolume_recursively "$i"
      done

      btrfs subvolume snapshot /btrfs_tmp/@blank /btrfs_tmp/@

      umount /btrfs_tmp
    '';
  };

  environment.persistence."/persist" = {
    hideMounts = true;
    files = [
      "/etc/machine-id"
      "/etc/ssh/ssh_host_ed25519_key"
      "/etc/ssh/ssh_host_ed25519_key.pub"
      "/etc/ssh/ssh_host_rsa_key"
      "/etc/ssh/ssh_host_rsa_key.pub"
    ];
    directories = [
      "/var/lib/nixos"
      "/var/log"
      "/var/cache"
      "/var/db/sudo"
      "/var/lib/bluetooth"
      "/var/lib/docker"
      "/var/lib/tailscale"
      "/var/lib/flatpak"
      "/etc/NetworkManager/system-connections"
      {
        directory = "/var/lib/noctalia-greeter";
        user = "greeter";
        group = "greeter";
        mode = "0750";
      }
      {
        directory = "/var/lib/ollama/models";
        user = "ollama";
        group = "ollama";
        mode = "0755";
      }
    ];
    users.lunomeu = {
      directories = [
        {
          directory = ".ssh";
          mode = "0700";
        }
        ".zen"
        ".cache/awww"
        ".config/chromium"
        ".cache/chromium"
        {
          # chave do "Safe Storage" do Chromium (cookies/logins cifrados);
          # sem isso a sessao do Google e a extensao Claude caem a cada boot
          directory = ".local/share/keyrings";
          mode = "0700";
        }
        ".pki"
        ".config/GIMP"
        ".config/beekeeper-studio"
        ".local/share/DBeaverData"
        ".anydesk"
        ".config/VSCodium"
        ".config/vesktop"
        ".local/share/TelegramDesktop"
        ".vscode-oss"
        ".claude"
        ".continue"
        ".platformio"
        ".config/nirimod"
        ".config/obs-studio"
        ".config/sunshine"
        ".config/bruno"
        ".local/share/Steam"
        ".steam"
        ".config/unity3d"
        ".klei"
        ".local/share/lutris"
        ".config/lutris"
        ".local/share/umu"
        ".cache/mesa_shader_cache"
        ".config/hydralauncher"
        ".var/app"
        "Games"
        ".local/state/noctalia"
        ".config/luciole"
        ".local/share/vscode-vibrancy"
        ".config/vscode-vibrancy-continued"
        "Downloads"
        "Documents"
        "nix"
        "Projects"
        "Templates"
        "Pictures"
        "Music"
        "Videos"
      ];
      files = [
        ".claude.json"
        ".zsh_history"
        ".config/niri/noctalia.kdl"
        ".local/share/applications/code-vibrancy.desktop"
        ".config/fastfetch/config.jsonc"
        ".local/share/user-places.xbel"
      ];
    };
  };
}
