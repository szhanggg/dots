{ pkgs, ... }:
let
  devLanguages = with pkgs; [
    go
    nodejs
    pnpm
    cargo
    rustup
    uv
    typescript
    typst
    erlang
    elixir
  ];
  lspServers = with pkgs; [
    basedpyright
    texlab
    typescript-language-server
    gopls
    nixfmt
    shellcheck-minimal
    shfmt
    aspell
    aspellDicts.en
    lua-language-server
    millet
    tinymist
  ];
  terminalTools = with pkgs; [
    neovim
    eza
    tmux
    cmake
    zstd
    inetutils
    hugo
    gdb
    binutils
    docker
    colima
    pandoc
    ripgrep
    fd
    fzf
    mosh
    imagemagick
    chezmoi
  ];
  cybersec = with pkgs; [ wireshark ghidra-bin ];
  guiApps = with pkgs; [
    iina
    sioyek
    aerospace
    sketchybar
    brave
  ];
  misc = with pkgs; [
    fontconfig
    fastfetch
  ];

  # Grouping the heavy TexLive setup
  # myTexLive = (pkgs.texlive.combine {
  #   inherit (pkgs.texlive) scheme-small latexmk luatex biber amsmath graphics
  #   koma-script babel-german hyperref fontawesome5 dvipng tcolorbox lstaddons listings;
  # });
in {
  environment.systemPackages =
    devLanguages ++
    lspServers ++
    terminalTools ++
    cybersec ++
    guiApps ++
    misc;
    # [
    #   myTexLive
    # ];

  # Path configuration
  environment.systemPath = [ "/opt/homebrew/bin" ];
}
