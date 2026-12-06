{
  flake.homeModules.extraPackages = {
    inputs,
    pkgs,
    ...
  }: let
    nuvio = pkgs.appimageTools.wrapType2 {
      pname = "nuvio";
      version = "0.1.41-alpha";

      src = pkgs.fetchurl {
        url = "https://github.com/NuvioMedia/NuvioDesktop/releases/download/0.1.41-alpha/Nuvio-Linux-x86_64-0.1.41-alpha.AppImage";
        hash = "sha256:2717e8900968462eb79ec663369dc15f003a12323f7c1c90240c611aa115c29d";
      };

      extraPkgs = pkgs:
        with pkgs; [
          # Media playback
          mpv

          # WebKit
          webkitgtk_4_1

          # GTK
          gtk3
          cairo
          glib

          # X11
          xorg.libXcomposite
          xorg.libX11

          # C++ runtime
          stdenv.cc.cc.lib
        ];
      extraInstallCommands = ''
        mkdir -p $out/share/applications

        cat > $out/share/applications/nuvio.desktop <<EOF
        [Desktop Entry]
        Name=Nuvio
        Comment=Nuvio Media Player
        Exec=$out/bin/nuvio
        Icon=Nuvio
        Terminal=false
        Type=Application
        Categories=AudioVideo;Video;
        StartupNotify=true
        StartupWMClass=com-nuvio-app-MainKt
        MimeType=x-scheme-handler/nuvio;x-scheme-handler/stremio;
        X-AppImage-Website=https://github.com/NuvioMedia/NuvioDesktop
        EOF
      '';
    };
  in {
    home.packages = with pkgs; [
      # Command-line tools
      tree
      libnotify
      timg
      brightnessctl
      # ventoy
      speedtest-cli

      # Terminal multiplexer
      herdr
      herdr-desktop

      # Utilities
      wl-clipboard
      zip
      unzip

      # Better LaTeX in Rust
      typst

      # Graphical file manager
      thunar

      # Office suite
      libreoffice

      # Proton apps
      proton-pass
      protonmail-desktop
      proton-vpn
      proton-vpn-cli
      proton-authenticator

      signal-desktop

      # Screenrecord
      obs-studio

      # Video editor
      kdePackages.kdenlive

      # Video viewers
      vlc
      mpv
      nuvio

      # My own image viewer
      inputs.iv.packages.${pkgs.stdenv.hostPlatform.system}.iv
    ];

    programs = {
      fd.enable = true;
      ripgrep.enable = true;
      fzf.enable = true;
      yazi.enable = true;
    };

    nixpkgs.config.permittedInsecurePackages = ["electron-41.9.1"];
  };
}
