{
  flake.nixosModules.sound = {
    services.pipewire = {
      enable = true;
      pulse.enable = true;
    };
  };
}
