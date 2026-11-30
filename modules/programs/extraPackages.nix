{
  flake.homeModules.extraPackages = {
    inputs,
    pkgs,
    ...
  }: {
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
