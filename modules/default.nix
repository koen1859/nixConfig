{
  self,
  inputs,
  ...
}: {
  flake = {
    nixosConfigurations = {
      nixlaptop = inputs.nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs;};
        modules = with self.nixosModules; [
          # Hardware config
          laptopHardware

          # System programs and services
          bootloader
          kernel
          networking
          powerManagement
          users
          zsh
          secrets
          greetd
          transmission
          sound
          security
          mango
          theme
          nix
          localsend
          virtualisation
          distrobox
          printing

          # Home-manager
          inputs.home-manager.nixosModules.home-manager
          {
            home-manager = {
              extraSpecialArgs = {inherit inputs;};
              # useGlobalPkgs = true;
              useUserPackages = true;
              users.koenstevens = {
                imports = with self.homeModules; [
                  zsh
                  secrets
                  mango
                  noctalia
                  fastfetch
                  nixcord
                  btop
                  latex
                  git
                  opencode
                  programming
                  theme
                  bash
                  foot
                  extraPackages
                  ssh
                  zathura
                  zoxide
                  zenBrowser
                  brave
                  chromium
                  neovim
                  spicetify
                  nh
                  distrobox
                ];
                home.stateVersion = "24.11";
              };
            };
          }
        ];
      };
      nixpc = inputs.nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs;};
        modules = with self.nixosModules; [
          # Hardware config
          pcHardware

          # Drivers
          nvidia

          # System programs and services
          bootloader
          kernel
          networking
          users
          zsh
          sshServer
          secrets
          greetd
          transmission
          sound
          security
          mango
          theme
          nix
          localsend
          virtualisation
          distrobox
          printing

          # Home-manager
          inputs.home-manager.nixosModules.home-manager
          {
            home-manager = {
              extraSpecialArgs = {inherit inputs;};
              # useGlobalPkgs = true;
              useUserPackages = true;
              users.koenstevens = {
                imports = with self.homeModules; [
                  zsh
                  secrets
                  mango
                  noctalia
                  fastfetch
                  nixcord
                  btop
                  latex
                  git
                  opencode
                  programming
                  theme
                  bash
                  foot
                  extraPackages
                  ssh
                  zathura
                  zoxide
                  zenBrowser
                  brave
                  chromium
                  neovim
                  spicetify
                  nh
                  distrobox
                ];
                home.stateVersion = "24.11";
              };
            };
          }
        ];
      };
    };
  };
}
