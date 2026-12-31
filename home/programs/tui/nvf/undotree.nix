{
  vim = {
    utility.undotree.enable = true;
    keymaps = [
      {
        key = "<leader>uu";
        mode = "n";
        silent = true;
        action = "<cmd>UndotreeToggle<cr>";
        desc = "Toggle Undotree";
      }
    ];
  };
}
