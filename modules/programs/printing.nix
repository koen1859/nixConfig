{
  flake.nixosModules.printing = {pkgs, ...}: {
    # Enable printing through CUPS
    services.printing = {
      enable = true;

      # Support automatic discovery of network printers
      drivers = with pkgs; [
        cups-filters
        cups-browsed
      ];
    };

    # Enable network printer discovery (mDNS)
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };
  };
}
