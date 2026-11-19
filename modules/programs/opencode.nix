{
  flake.homeModules.opencode = {pkgs, ...}: {
    programs.opencode.enable = true;
    home.packages = [pkgs.opencode-desktop];
  };
}
