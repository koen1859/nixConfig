{
  flake.nixosModules.pcHardware = {
    config,
    lib,
    modulesPath,
    ...
  }: {
    imports = [
      (modulesPath + "/installer/scan/not-detected.nix")
    ];

    boot.initrd.availableKernelModules = ["xhci_pci" "ahci" "nvme" "usbhid" "usb_storage" "sd_mod"];
    boot.initrd.kernelModules = [];
    boot.kernelModules = ["kvm-intel"];
    boot.extraModulePackages = [];

    fileSystems."/" = {
      device = "/dev/mapper/luks-27420e54-f9fa-42fe-ada3-a795edd73476";
      fsType = "ext4";
    };

    boot.initrd.luks.devices."luks-27420e54-f9fa-42fe-ada3-a795edd73476".device = "/dev/disk/by-uuid/27420e54-f9fa-42fe-ada3-a795edd73476";
    boot.initrd.luks.devices."luks-72a79a2a-4b9f-4bfd-8ccb-be57ae84b440".device = "/dev/disk/by-uuid/72a79a2a-4b9f-4bfd-8ccb-be57ae84b440";

    fileSystems."/boot" = {
      device = "/dev/disk/by-uuid/3EA4-737B";
      fsType = "vfat";
      options = ["fmask=0077" "dmask=0077"];
    };

    swapDevices = [
      {device = "/dev/mapper/luks-72a79a2a-4b9f-4bfd-8ccb-be57ae84b440";}
    ];

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;

    # Dual boot with Windows
    boot.loader.limine.extraEntries = ''
      /Windows
        protocol: efi
        path: boot():///EFI/Microsoft/Boot/bootmgfw.efi
    '';

    networking.hostName = "nixpc";
    system.stateVersion = "24.11";

    time.timeZone = "Europe/Amsterdam";
    i18n.defaultLocale = "en_US.UTF-8";
  };
}
