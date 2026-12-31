{
  pkgs,
  lib,
  ...
}: {
  programs.zsh.enable = true;
  users.users.lunomeu.shell = pkgs.zsh;

  home-manager.users.lunomeu = {
    programs.zsh = {
      enable = true;
      shellAliases = {
        pokefetch = "krabby random | fastfetch --file-raw -";
      };
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      historySubstringSearch = {
        enable = true;
        searchUpKey = ["^[[A" "^[OA"];
        searchDownKey = ["^[[B" "^[OB"];
      };
      history = {
        size = 50000;
        save = 50000;
        share = true;
        extended = true;
        ignoreAllDups = true;
      };
      plugins = [
        {
          name = "powerlevel10k";
          src = pkgs.zsh-powerlevel10k;
          file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
        }
      ];
      initContent = lib.mkMerge [
        (lib.mkOrder 500 ''
          if [[ -r "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh" ]]; then
            source "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh"
          fi
        '')
        (lib.mkOrder 560 ''
          zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
          HISTORY_SUBSTRING_SEARCH_ENSURE_UNIQUE=1
        '')
        (lib.mkOrder 1000 ''
          [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
        '')
      ];
    };

    programs.fzf = {
      enable = true;
      enableZshIntegration = true;
    };

    programs.zoxide = {
      enable = true;
      enableZshIntegration = true;
    };

    programs.eza = {
      enable = true;
      enableZshIntegration = true;
      icons = "auto";
    };

    programs.bat.enable = true;

    home.packages = with pkgs; [
      fastfetch
      krabby
    ];

    home.file.".p10k.zsh".source = ./p10k.zsh;
  };

  environment.persistence."/persist".users.lunomeu.files = [
    ".zsh_history"
    ".config/fastfetch/config.jsonc"
  ];
}
