{
  flake.homeModules.bash = {pkgs, ...}: {
    programs = {
      bash = {
        enable = true;
        initExtra = ''
          eval "$(${pkgs.direnv}/bin/direnv hook bash)"
        '';
        shellAliases = {
          ls = "${pkgs.lsd}/bin/lsd --color=auto";
          grep = "grep --color=auto";
          ll = "${pkgs.lsd}/bin/lsd -l --color=auto";
          ".." = "cd ..";
        };
      };
    };
  };
}
