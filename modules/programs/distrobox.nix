{
  flake.nixosModules.distrobox = {pkgs, ...}: {
    virtualisation.docker = {
      enable = true;
    };
    environment.systemPackages = with pkgs; [
      distrobox
      distrobox-tui
    ];
  };
  flake.homeModules.distrobox = {
    programs.distrobox = {
      enable = true;
      containers = {
        fedora = {
          image = "fedora:45";
        };
      };
    };
  };
}
