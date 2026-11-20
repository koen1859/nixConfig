{
  flake.homeModules.ssh = {config, ...}: {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "router" = {
          hostname = "192.168.1.1";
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
        "rpi5" = {
          hostname = "83.82.23.172";
          user = "koenstevens";
          identityFile = "${config.sops.secrets.ssh_private_key.path}";
        };
        "git_rpi5" = {
          hostname = "83.82.23.172";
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
