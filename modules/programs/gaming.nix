{
  flake.nixosModules.gaming = {inputs, ...}: {
    imports = [
      inputs.nix-gaming.nixosModules.platformOptimizations
    ];

    programs = {
      gamescope = {
        enable = true;
        capSysNice = true;
      };
      steam = {
        enable = true;
        gamescopeSession.enable = true;
        platformOptimizations.enable = true;
      };
      gamemode.enable = true;
    };
  };
}
