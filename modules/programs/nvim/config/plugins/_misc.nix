{pkgs, ...}: let
  # pandoc = pkgs.stdenv.mkDerivation {
  #   pname = "pandoc";
  #   version = "3.11";
  #   src = pkgs.fetchurl {
  #     url = "https://github.com/jgm/pandoc/releases/download/3.11/pandoc-3.11-linux-amd64.tar.gz";
  #     hash = "sha256-N+2zu89yL5IaAJlBv1h04uDAkmMibJtKLZgHiMsGKrY=";
  #   };
  #   sourceRoot = "pandoc-3.11";
  #   installPhase = ''
  #     mkdir -p $out/bin
  #     cp bin/pandoc $out/bin
  #   '';
  #   meta.mainProgram = "pandoc";
  # };
  # quarto = pkgs.quarto.override {
  #   inherit pandoc;
  # };
in {
  vim = {
    autopairs.nvim-autopairs.enable = true;
    binds = {
      whichKey.enable = true;
      cheatsheet.enable = true;
    };
    git.enable = true;
    utility = {
      oil-nvim.enable = true;
      surround.enable = true;
      diffview-nvim.enable = true;
    };
    filetree.nvimTree = {
      enable = true;
      mappings = {
        toggle = "<leader>fe";
      };
      openOnSetup = false;
    };
    visuals = {
      nvim-web-devicons.enable = true;
      nvim-cursorline.enable = true;
      highlight-undo.enable = true;
      indent-blankline.enable = true;
    };
    mini.tabline.enable = false;
    startPlugins = with pkgs.vimPlugins; [
      vimtex
      undotree
      harpoon2
      vim-dadbod
      vim-dadbod-ui
      vim-dadbod-completion
      zen-mode-nvim
      quarto-nvim
      vim-unicoder
      typst-vim
      typst-preview-nvim
      texpresso-vim
      markdown-nvim
      markdown-preview-nvim
      lazygit-nvim
    ];
    extraPackages = with pkgs; [
      texpresso
      (texliveFull.withPackages
        (ps:
          with ps; [
            latexmk
            amsmath
            marvosym
            bbm-macros
            minted
            texcount
            tocbibind
            latexindent
            adjustbox
            algpseudocodex
            algorithmicx
            algorithms
            fifo-stack
            varwidth
            tabto-ltx
            totcount
          ]))
      quarto
      lazygit
    ];
    # luaConfigRC.quarto-env = ''
    #   vim.env.PATH = "${quarto}/bin:" .. vim.env.PATH
    # '';
    extraPlugins = {
      compiler = {
        package = pkgs.vimPlugins.compiler-nvim;
        setup = "require('compiler').setup {}";
      };
      csvview = {
        package = pkgs.vimPlugins.csvview-nvim;
        setup = "require('csvview').setup {}";
      };
      neoscroll = {
        package = pkgs.vimPlugins.neoscroll-nvim;
        setup = "require('neoscroll').setup {}";
      };
    };
  };
}
