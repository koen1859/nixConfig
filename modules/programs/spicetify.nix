{
  flake.homeModules.spicetify = {
    inputs,
    pkgs,
    config,
    # lib,
    ...
  }: let
    spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
  in {
    # nixpkgs.config.allowUnfreePredicate = pkg: let
    #   name = lib.getName pkg;
    # in
    #   builtins.elem name ["spotify"]
    #   || lib.hasPrefix "spicetify-" name;
    nixpkgs.config.allowUnfree = true;
    imports = [inputs.spicetify-nix.homeManagerModules.default];
    programs.spicetify = {
      enable = true;
      theme = spicePkgs.themes.default;
      customColorScheme = with config.lib.stylix.colors; {
        text = "${base0D}";
        subtext = "${base0D}";
        sidebar-text = "${base0D}";
        main = "${base00}";
        sidebar = "${base01}";
        player = "${base01}";
        card = "${base00}";
        shadow = "${base03}";
        selected-row = "${base03}";
        button = "${base0F}";
        button-active = "${base0D}";
        button-disabled = "${base0E}";
        tab-active = "${base03}";
        notification = "${base0A}";
        notification-error = "${base0F}";
        misc = "${base0D}";
        alt-text = "${base0D}";
        player-bar-bg = "${base01}";
        accent = "${base06}";
      };
      enabledExtensions = with spicePkgs.extensions; [
        shuffle
        trashbin
        powerBar
        history
      ];
    };
  };
}
