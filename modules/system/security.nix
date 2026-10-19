{
  flake.nixosModules.security = {
    services.gnome.gnome-keyring.enable = true;
    security.pam.services = {
      greetd.enableGnomeKeyring = true;
      login.enableGnomeKeyring = true;
    };
    programs.seahorse.enable = true;
  };
}
