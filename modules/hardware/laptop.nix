{
  flake.nixosModules.laptopHardware = {
    config,
    lib,
    modulesPath,
    ...
  }: {
    imports = [
      (modulesPath + "/installer/scan/not-detected.nix")
    ];

    boot.initrd.availableKernelModules = ["vmd" "xhci_pci" "ahci" "nvme" "usb_storage" "sd_mod"];
    boot.initrd.kernelModules = [];
    boot.kernelModules = ["kvm-intel"];
    boot.extraModulePackages = [];

    fileSystems."/" = {
      device = "/dev/mapper/luks-e1941e85-f779-4c9e-adce-b6108a3cf617";
      fsType = "ext4";
    };

    boot.initrd.luks.devices."luks-e1941e85-f779-4c9e-adce-b6108a3cf617".device = "/dev/disk/by-uuid/e1941e85-f779-4c9e-adce-b6108a3cf617";
    boot.initrd.luks.devices."luks-6046f038-a0a6-4f6b-8568-acda1cb5dc90".device = "/dev/disk/by-uuid/6046f038-a0a6-4f6b-8568-acda1cb5dc90";

    fileSystems."/boot" = {
      device = "/dev/disk/by-uuid/BA47-39A6";
      fsType = "vfat";
      options = ["fmask=0077" "dmask=0077"];
    };

    swapDevices = [
      {device = "/dev/mapper/luks-6046f038-a0a6-4f6b-8568-acda1cb5dc90";}
    ];

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

    boot.loader.limine.extraEntries = ''
      /Gentoo
        protocol: efi
        path: boot():/EFI/Linux/gentoo-6.18.57-gentoo-dist-bin.efi
    '';

    networking.hostName = "nixlaptop";
    system.stateVersion = "24.11";

    time.timeZone = "Europe/Amsterdam";
    i18n.defaultLocale = "en_US.UTF-8";
  };
}
