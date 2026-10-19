{
  flake.nixosModules.transmission = {
    inputs,
    config,
    ...
  }: {
    imports = [
      inputs.nixarr.nixosModules.default
    ];
    nixarr = {
      enable = true;

      vpn = {
        enable = true;
        wgConf = "${config.sops.secrets.wg-conf.path}";
      };

      transmission = {
        enable = true;
        vpn.enable = true;
        peerPort = 51820;
        openFirewall = true;
      };
    };
  };
}
