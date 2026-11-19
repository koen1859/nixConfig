{pkgs, ...}: {
  vim.treesitter = {
    enable = true;
    fold = false;
    grammars = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
      r
      rnoweb
      python
      nix
      php
      lua
      typst
      sql
      html
      c
      cpp
      bibtex
      bash
      cmake
      comment
      json
      java
      javascript
      llvm
      markdown
      markdown-inline
      scss
      yaml
      zsh
      matlab
    ];
  };
}
