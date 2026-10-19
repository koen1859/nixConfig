{
  flake.nixosModules.zsh = {pkgs, ...}: {
    programs.zsh.enable = true;
    users.defaultUserShell = pkgs.zsh;
  };
  flake.homeModules.zsh = {
    pkgs,
    lib,
    ...
  }: {
    programs.zsh = {
      enable = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      oh-my-zsh = {
        enable = true;
      };

      plugins = [
        {
          name = "powerlevel10k";
          src = pkgs.zsh-powerlevel10k;
          file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
        }
        {
          name = "powerlevel10k-config";
          src = lib.cleanSource ./p10k-config;
          file = "p10k.zsh";
        }
        {
          name = "zsh-vi-mode";
          src = pkgs.zsh-vi-mode;
          file = "share/zsh-vi-mode/zsh-vi-mode.plugin.zsh";
        }
        {
          name = "zsh-fzf-history-search";
          src = pkgs.zsh-fzf-history-search;
          file = "share/zsh-fzf-history-search/zsh-fzf-history-search.plugin.zsh";
        }
      ];

      initContent = ''
        eval "$(${pkgs.direnv}/bin/direnv hook zsh)"
      '';

      shellAliases = {
        ls = "${pkgs.eza}/bin/eza --icons";
        lt = "${pkgs.eza}/bin/eza --icons -TL 2";
        cd = "${pkgs.zoxide}/bin/z";
        ff = "${pkgs.fzf}/bin/fzf";
        grep = "grep --color=auto";
        ".." = "${pkgs.zoxide}/bin/z ..";
        gd = "${pkgs.git}/bin/git diff";
        ns = "${pkgs.nix-search-tv}/bin/nix-search-tv print | ${pkgs.fzf}/bin/fzf --preview '${pkgs.nix-search-tv}/bin/nix-search-tv preview {}' --scheme history";
      };
    };
  };
}
