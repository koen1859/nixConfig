{
  vim = {
    mini.files = {enable = true;};
    keymaps = [
      {
        key = "-";
        mode = "n";
        action = "<cmd>:lua MiniFiles.open()<CR>";
        desc = "Mini files";
      }
    ];
  };
}
