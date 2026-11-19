{
  flake.nixosModules.users = {
    users = {
      users = {
        koenstevens = {
          isNormalUser = true;
          initialPassword = "password";
          extraGroups = ["root" "wheel" "networkmanager" "docker"];
        };
      };
    };
  };
}
