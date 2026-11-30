{
  flake.homeModules.programming = {pkgs, ...}: let
    rPackages = with pkgs.rPackages; [
      readxl
      rmarkdown
      stringi
      stringr
      survival
      xtable
      ggplot2
      quarto
      dplyr
      tidyverse
    ];
  in {
    home.packages = with pkgs; [
      (python314.withPackages (ps:
        with ps; [
          ipython

          polars
          pandas
          requests
          geopandas
          shapely
          matplotlib
          numpy
          ruff
          ty
          scikit-learn
        ]))
      (rWrapper.override {
        packages = rPackages;
      })
      direnv
      quarto
      gcc
      gnumake
    ];
    programs.java.enable = true;
  };
}
