{
  vim = {
    telescope = {
      enable = true;
      mappings = {
        findFiles = "<leader>ff";
        liveGrep = "<leader>sg";
        buffers = "<leader>fb";
        helpTags = "<leader>fh";
        open = "<leader>ft";
        resume = "<leader>fR";

        gitFiles = "<leader>fvf";
        gitCommits = "<leader>fvcw";
        gitBufferCommits = "<leader>fvcb";
        gitBranches = "<leader>fvb";
        gitStatus = "<leader>fvs";
        gitStash = "<leader>fvx";

        lspDocumentSymbols = "<leader>ss";
        lspWorkspaceSymbols = "<leader>sS";
        lspReferences = "gr";
        lspImplementations = "gI";
        lspDefinitions = "gd";
        lspTypeDefinitions = "gy";
        diagnostics = "<leader>sd";

        treesitter = "<leader>fs";
      };
    };
    projects.project-nvim.enable = true;
    notes.todo-comments.mappings.telescope = "<leader>st";
    utility = {
      snacks-nvim = {
        setupOpts = {
          picker.enabled = true;
          explorer.enabled = false;
        };
      };
    };
    keymaps = [
      # Top Pickers & Explorer
      {
        key = "<leader> ";
        mode = "n";
        silent = true;
        action = "<cmd>Telescope find_files<cr>";
        desc = "Find Files";
      }
      {
        key = "<leader>e";
        mode = "n";
        silent = true;
        action = "<cmd>Oil<cr>";
        desc = "File Explorer (Oil)";
      }
      {
        key = "<leader>/";
        mode = "n";
        silent = true;
        action = "<cmd>Telescope current_buffer_fuzzy_find<cr>";
        desc = "Buffer Lines";
      }

      # Find
      {
        key = "<leader>f:";
        mode = "n";
        silent = true;
        action = "<cmd>Telescope command_history<cr>";
        desc = "Command History";
      }
      {
        key = "<leader>fc";
        mode = "n";
        silent = true;
        action = "<cmd>Telescope commands<cr>";
        desc = "Commands";
      }
      {
        key = "<leader>fr";
        mode = "n";
        silent = true;
        action = "<cmd>Telescope oldfiles<cr>";
        desc = "Recent Files";
      }
      {
        key = "<leader>fn";
        mode = "n";
        silent = true;
        action = "<cmd>lua Snacks.picker.notifications()<cr>";
        desc = "Notification History";
      }

      # Grep
      {
        key = "<leader>sw";
        mode = "n";
        silent = true;
        action = "<cmd>Telescope grep_string<cr>";
        desc = "Grep word under cursor";
      }
      {
        key = "<leader>sw";
        mode = "v";
        silent = true;
        lua = true;
        desc = "Grep visual selection";
        action = ''
          function()
            local start_pos = vim.fn.getpos("'<")
            local end_pos = vim.fn.getpos("'>")
            local lines = vim.fn.getline(start_pos[2], end_pos[2])
            if type(lines) == "string" then lines = {lines} end
            if #lines == 0 then return end
            lines[#lines] = string.sub(lines[#lines], 1, end_pos[3])
            lines[1] = string.sub(lines[1], start_pos[3])
            local search = table.concat(lines, "\n")
            if search == "" then return end
            require("telescope.builtin").grep_string({ search = search })
          end
        '';
      }
      {
        key = "<leader>sr";
        mode = "n";
        silent = true;
        action = "<cmd>nohlsearch<cr>";
        desc = "Reset search";
      }

      {
        key = "gD";
        mode = "n";
        silent = true;
        action = "<cmd>Telescope lsp_declarations<cr>";
        desc = "Goto Declaration";
      }
    ];
  };
}
