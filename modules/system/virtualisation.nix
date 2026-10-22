{
  flake.nixosModules.virtualisation = {
    programs = {
      virt-manager.enable = true;
      dconf.enable = true;
    };
    users.groups.libvirtd.members = ["koenstevens"];

    virtualisation = {
      libvirtd = {
        enable = true;
        qemu = {
          swtpm.enable = true;
        };
      };
    };
  };
}
