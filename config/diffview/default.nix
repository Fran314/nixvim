{
  plugins.diffview = {
    enable = true;
    settings.hooks.diff_buf_win_enter.__raw = ''
      function(_, winid)
        vim.wo[winid].foldenable = false
      end
    '';
  };

  keymaps = [
    {
      mode = "n";
      key = "<leader>gd";
      action = "<cmd>DiffviewOpen<CR>";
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
