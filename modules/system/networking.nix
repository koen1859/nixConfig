{...}: {
  flake.nixosModules.networking = {pkgs, ...}: {
    # Bluetooth
    hardware.bluetooth.enable = true;
    services.blueman.enable = true;

    networking = {
      # WiFi
      networkmanager = {
        enable = true;
        wifi.powersave = false;
      };
      wireless.enable = true;

      # VPN
      wireguard.enable = true;
    };
    # VPN
    environment.systemPackages = with pkgs; [wireguard-tools];

    # Speed up boot time, do not need to be connected to login to userspace
    systemd.services.NetworkManager-wait-online.enable = false;
  };
}
