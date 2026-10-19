{...}: {
  flake.nixosModules.bootloader = {pkgs, ...}: {
    boot = {
      loader = {
        limine = {
          enable = true;
          secureBoot = {
            enable = true;
            autoGenerateKeys = true;
            autoEnrollKeys = {
              enable = true;
              extraArgs = [
                "--microsoft"
                "--firmware-builtin"
              ];
            };
          };
          efiSupport = true;
        };
        timeout = 30;
        efi.canTouchEfiVariables = true;
        efi.efiSysMountPoint = "/boot";
      };
    };
    environment.systemPackages = with pkgs; [sbctl tpm2-tss];
  };
}
