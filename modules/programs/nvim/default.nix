{
  flake.homeModules.neovim = {
    inputs,
    pkgs,
    ...
  }: {
    home.sessionVariables = {
      EDITOR = "nvim";
    };
    home.packages = [
      (inputs.nvf.lib.neovimConfiguration {
        inherit pkgs;
        modules = [./config/_default.nix];
      }).neovim
    ];
  };
}
