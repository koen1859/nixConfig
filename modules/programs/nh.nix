{
  flake.homeModules.nh = {
    programs.nh = {
      enable = true;
      flake = "/home/koenstevens/nixConfig/";
      clean = {
        enable = true;
        dates = "weekly";
        extraArgs = "--keep-since 28d";
      };
    };
  };
}
