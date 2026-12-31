{
  vim = {
    utility.diffview-nvim.enable = true;
    keymaps = [
      {
        key = "<leader>gd";
        mode = "n";
        silent = true;
        action = "<cmd>DiffviewOpen<cr>";
        desc = "Diffview Open";
      }
      {
        key = "<leader>gh";
        mode = "n";
        silent = true;
        action = "<cmd>DiffviewFileHistory<cr>";
        desc = "Diffview File History";
      }
      {
        key = "<leader>gq";
        mode = "n";
        silent = true;
        action = "<cmd>DiffviewClose<cr>";
        desc = "Diffview Close";
      }
    ];
  };
}
