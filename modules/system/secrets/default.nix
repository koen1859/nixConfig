{
  flake.nixosModules.secrets = {
    inputs,
    pkgs,
    ...
  }: {
    imports = [
      inputs.sops-nix.nixosModules.sops
    ];
    environment.systemPackages = [pkgs.sops];
    sops = {
      age.keyFile = "/var/lib/sops-nix/keys.txt";
      defaultSopsFile = ./secrets.yaml;
      secrets = {
        "vpn_private_key" = {};
        "ssh_public_key" = {
          owner = "koenstevens";
        };
        "wg-conf" = {};
      };
    };
  };
  flake.homeModules.secrets = {
    inputs,
    pkgs,
    ...
  }: {
    imports = [
      inputs.sops-nix.homeModules.sops
    ];
    home.packages = [pkgs.sops];
    sops = {
      age.keyFile = "/home/koenstevens/.keys.txt";
      defaultSopsFile = ./secrets.yaml;
      secrets."ssh_private_key" = {};
      secrets."home_ip" = {};
    };
  };
}
