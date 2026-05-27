{ pkgs, self, ... }: {
  nix.settings.experimental-features = "nix-command flakes";

  system.primaryUser = "stephen";
  system.stateVersion = 6;
  nixpkgs.hostPlatform = "aarch64-darwin";

  # Shell configuration
  programs.fish = {
    enable = true;
  };

  environment.shells = [ pkgs.fish ];

  environment.systemPath = [
    "/opt/homebrew/opt/llvm/bin"
    "/opt/homebrew/bin"
    "/usr/local/bin"
    "/Users/stephen/.local/bin"
    "/Users/stephen/src/smlformat"
    "/Users/stephen/.config/emacs/bin"
  ];

  # MacOS Defaults
  system.defaults = {
    dock.autohide = true;
    dock.persistent-apps = [
      "/System/Applications/Messages.app"
      "/System/Applications/Mail.app"
      "/Applications/Ghostty.app"
    ];
    finder.FXPreferredViewStyle = "clmv";
    loginwindow.GuestEnabled = false;
  };

  # Activation scripts
  system.activationScripts.postActivation.text = ''
    ln -sfn ${pkgs.libtool}/bin/libtool /usr/local/bin/glibtool
  '';

}
