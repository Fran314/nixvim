{
  plugins.diffview = {
    enable = true;
    settings = {
      hooks.diff_buf_win_enter.__raw = ''
        function(_, winid)
          vim.wo[winid].foldenable = false
        end
      '';
      file_panel.win_config.__raw = ''
        function()
          local height = math.floor(vim.o.lines * 0.8)
          local width = 40
          return {
            type = "float",
            relative = "editor",
            border = "rounded",
            width = width,
            height = height,
            row = math.floor((vim.o.lines - height) / 2),
            col = 2,
          }
        end
      '';
      keymaps = {
        view = [
          {
            mode = "n";
            key = "à";
            action.__raw = "require('diffview.actions').focus_files";
            description = "Open changes panel";
          }
        ];
        file_panel = [
          {
            mode = "n";
            key = "à";
            action.__raw = "require('diffview.actions').toggle_files";
            description = "Toggle changes panel";
          }
          {
            mode = "n";
            key = "q";
            action.__raw = "require('diffview.actions').toggle_files";
            description = "Close changes panel";
          }
        ];
      };
    };
  };

  keymaps = [
    {
      mode = "n";
      key = "<leader>gd";
      action.__raw = ''
        function()
          local lib = require('diffview.lib')
          if lib.get_current_view() then
            vim.cmd('DiffviewClose')
            return
          end
          for _, view in ipairs(lib.views) do
            if view.tabpage and vim.api.nvim_tabpage_is_valid(view.tabpage) then
              vim.api.nvim_set_current_tabpage(view.tabpage)
              return
            end
          end
          vim.cmd('DiffviewOpen')
        end
      '';
      options = {
        desc = "[g]it [d]iff view";
      };
    }
    {
      mode = "n";
      key = "<leader>gq";
      action = "<cmd>DiffviewClose<CR>";
      options = {
        desc = "[g]it diff view [q]uit";
      };
    }
    {
      mode = "n";
      key = "<leader>gh";
      action = "<cmd>DiffviewFileHistory<CR>";
      options = {
        desc = "[g]it repo [h]istory";
      };
    }
    {
      mode = "n";
      key = "<leader>gH";
      action = "<cmd>DiffviewFileHistory %<CR>";
      options = {
        desc = "[g]it file [H]istory";
      };
    }
  ];
}
