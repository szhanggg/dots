{ pkgs, ... }:

let
  emacs-mac-jdtsmith = pkgs.stdenv.mkDerivation rec {
    pname = "emacs-mac";
    version = "30.1-exp";

    src = pkgs.fetchFromGitHub {
      owner = "jdtsmith";
      repo = "emacs-mac";
      rev = "emacs-mac-30_1_exp";
      sha256 = "sha256-jqj0rmVepGEcDKzvt6B3wYfvEFyum+ZMzkCf+M5gj2s=";
    };

    nativeBuildInputs = with pkgs; [
      autoconf
      automake
      pkg-config
      texinfo
      makeWrapper
      # Helps find system tools like codesign during build
      buildPackages.darwin.sigtool
    ];

    buildInputs = with pkgs; [
      gnutls
      libxml2
      jansson
      librsvg
      tree-sitter
      libgccjit
      ncurses
    ];

    # Fix for 'codesign' not found in isolated build environments
    preBuild = ''
      export PATH=$PATH:/usr/bin
    '';

    configureFlags = [
      "--with-native-compilation"
      "--with-tree-sitter"
      "--enable-mac-app=$out/Applications" # Install directly to Nix store
      "--enable-mac-self-contained"
    ];

    # Optimized for Apple Silicon; avoids 'native' impurity warnings
    CFLAGS = "-O2 -mcpu=apple-m1";

    preConfigure = "./autogen.sh";

    # Standard buildPhase and installPhase are handled automatically by stdenv.mkDerivation

    postInstall = ''
      # 1. Ensure the system bin directory exists
      mkdir -p $out/bin

      # 2. Fix Native-Lisp: Emacs 30 needs this in 'Contents/Frameworks'
      # We find the folder first to avoid 'directory not found' errors
      NATIVE_LISP_SRC=$(find . -name "native-lisp" -type d -print -quit)
      if [ -n "$NATIVE_LISP_SRC" ]; then
        mkdir -p $out/Applications/Emacs.app/Contents/Frameworks
        cp -r "$NATIVE_LISP_SRC" $out/Applications/Emacs.app/Contents/Frameworks/
      fi

      # 3. Dynamic Binary Linking (The Fix for 'Broken Symlink' errors)
      # We search $out/Applications/Emacs.app for the real executables

      # Find the main Emacs binary (usually in Contents/MacOS/Emacs)
      REAL_EMACS=$(find $out/Applications -name "Emacs" -type f -executable -print -quit)
      if [ -z "$REAL_EMACS" ]; then
        # Fallback for wrapper scripts like Emacs.sh
        REAL_EMACS=$(find $out/Applications -name "Emacs.sh" -type f -executable -print -quit)
      fi

      # Find emacsclient (can be in bin/ or MacOS/)
      REAL_CLIENT=$(find $out/Applications -name "emacsclient" -type f -executable -print -quit)

      # Only create the links if we actually found the targets
      if [ -n "$REAL_EMACS" ]; then
        ln -s "$REAL_EMACS" $out/bin/emacs
      fi

      if [ -n "$REAL_CLIENT" ]; then
        ln -s "$REAL_CLIENT" $out/bin/emacsclient
      fi
    '';

  };
in
{
  environment.systemPackages = [
    emacs-mac-jdtsmith
  ];

  # Force nix-darwin to recognize and link the Applications folder
  environment.pathsToLink = [ "/Applications" ];

  # Automation for macOS Spotlight/Aerospace recognition
  system.activationScripts.postActivation.text = ''
    echo "Linking Emacs to /Applications..."
    ln -sfn /run/current-system/sw/Applications/Emacs.app /Applications/Emacs.app
  '';
}
