{
  flake.homeModules.ssh = {config, ...}: {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "router" = {
          hostname = "212.204.165.166";
          user = "root";
          identityFile = "${config.sops.secrets.ssh_private_key.path}";
        };
        "github.com" = {
          user = "git";
          identityFile = "${config.sops.secrets.ssh_private_key.path}";
        };
        "gitlab.com" = {
          user = "git";
          identityFile = "${config.sops.secrets.ssh_private_key.path}";
        };
        "habrok" = {
          hostname = " interactive1.hb.hpc.rug.nl";
          user = "s5302137";
          identityFile = "${config.sops.secrets.ssh_private_key.path}";
        };
      };
    };
  };
}
