{
  flake.nixosModules.greetd = {pkgs, ...}: {
    services.greetd = {
      enable = true;
      useTextGreeter = true;
      settings = {
        default_session = {
          command = "${pkgs.tuigreet}/bin/tuigreet --time --user-menu --remember --cmd mango";
        };
      };
    };
  };
}
