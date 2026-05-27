{ pkgs, ... }: {
  fonts.packages = with pkgs; [
    # Nerd Fonts (Modern individual package syntax)
    alegreya
    nerd-fonts.jetbrains-mono
    nerd-fonts.geist-mono
    nerd-fonts.terminess-ttf
    nerd-fonts.iosevka
    nerd-fonts.symbols-only
  ];
}
