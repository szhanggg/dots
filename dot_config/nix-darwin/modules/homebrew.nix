{ ... }: {
  homebrew = {
    enable = true;
    onActivation.cleanup = "uninstall";
    onActivation.autoUpdate = true;
    onActivation.upgrade = true;

    taps = [
      "asmvik/formulae"
    ];

    brews = [
      "libvterm"
      "asmvik/formulae/yabai"
      "asmvik/formulae/skhd"
      "tree-sitter-cli"
    ];

    casks = [
      "ghostty"
      "logseq"
      "obs"
    ];
  };
}
