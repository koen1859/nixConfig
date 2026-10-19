{
  flake.nixosModules.nvidia = {
    lib,
    config,
    pkgs,
    ...
  }: {
    nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) ["nvidia-x11" "nvidia-settings"];
    services.xserver.videoDrivers = ["nvidia"];

    hardware.nvidia = {
      open = true;
      package = (pkgs.linuxPackagesFor config.boot.kernelPackages.kernel).nvidiaPackages.stable;
    };
  };
}
