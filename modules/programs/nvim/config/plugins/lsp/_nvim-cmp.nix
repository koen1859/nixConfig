{
  vim = {
    autocomplete.nvim-cmp = {
      enable = true;
    };
    #   mini.completion = {
    #     enable = true;
    #     setupOpts = lib.mkLuaInline ''
    #       {
    #         window = {
    #           info = {
    #             height = 15,
    #             width = 50,
    #             border = 'single',
    #           },
    #           signature = {
    #             height = 10,
    #             width = 50,
    #             border = 'single',
    #           },
    #         },
    #       }
    #     '';
    #   };
    #   keymaps = [
    #     {
    #       key = "<Tab>";
    #       mode = ["i"];
    #       action = "<C-n>";
    #       desc = "";
    #     }
    #     {
    #       key = "<S-Tab>";
    #       mode = ["i"];
    #       action = "<C-p>";
    #       desc = "";
    #     }
    #   ];
  };
}
