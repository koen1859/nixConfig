{
  flake.nixosModules.theme = {
    inputs,
    pkgs,
    ...
  }: {
    imports = [
      inputs.stylix.nixosModules.stylix
    ];
    stylix = {
      enable = true;
      homeManagerIntegration.autoImport = false;
      image = ../../wallpapers/gruvbox-mountain-village.png;
      polarity = "dark";
      base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-material-dark-hard.yaml";
      cursor = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Classic";
        size = 16;
      };
      fonts = {
        monospace = {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetBrains Mono";
        };
        sansSerif = {
          package = pkgs.montserrat;
          name = "Montserrat";
        };
        serif = {
          package = pkgs.montserrat;
          name = "Montserrat";
        };
        sizes = {
          applications = 16;
          terminal = 16;
          desktop = 16;
          popups = 16;
        };
      };
      targets = {
        kmscon.enable = false;
      };
      autoEnable = true;
    };
  };
  flake.homeModules.theme = {
    inputs,
    pkgs,
    ...
  }: {
    imports = [
      inputs.stylix.homeModules.stylix
    ];
    qt.enable = true;
    stylix = {
      enable = true;
      image = ../../wallpapers/gruvbox-mountain-village.png;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-material-dark-hard.yaml";
      polarity = "dark";
      opacity.terminal = 1.0;
      cursor = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Classic";
        size = 16;
      };
      icons = {
        enable = true;
        package = pkgs.gruvbox-plus-icons;
        dark = "Gruvbox-Plus-Dark";
        light = "Gruvbox-Plus-Dark";
      };
      autoEnable = true;
      targets = {
        noctalia-shell.enable = false;
        waybar.enable = false;
        spicetify.enable = false;
        firefox = {
          profileNames = ["default"];
          colorTheme.enable = true;
        };
        zen-browser = {
          profileNames = ["default"];
        };
      };
    };
  };
}
