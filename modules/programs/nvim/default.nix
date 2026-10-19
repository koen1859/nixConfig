{
  flake.homeModules.neovim = {
    inputs,
    pkgs,
    ...
  }: {
    home.packages = [
      (inputs.nvf.lib.neovimConfiguration {
        inherit pkgs;
        modules = [./config/_default.nix];
      }).neovim
    ];
  };
}
