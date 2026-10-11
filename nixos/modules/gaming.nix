{pkgs, ...}: {
  # ja liga hardware.graphics.enable32Bit e o suporte 32 bits do audio
  programs.steam = {
    enable = true;
    # Proton-GE aparece em Steam > Compatibilidade como mais uma versao do Proton
    extraCompatPackages = with pkgs; [proton-ge-bin];
  };

  # opcao de lancamento do jogo na Steam: gamemoderun %command%
  programs.gamemode.enable = true;
}
