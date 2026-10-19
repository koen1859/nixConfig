{
  flake.homeModules.git = {pkgs, ...}: {
    home.packages = [pkgs.onefetch];
    programs = {
      lazygit.enable = true;
      git = {
        enable = true;
        settings = {
          user = {
            name = "koenstevens";
            email = "gitlab.slurp563@passmail.net";
          };
          init.defaultBranch = "main";
        };
      };
    };
  };
}
