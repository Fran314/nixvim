{
  # Adds git related signs to the gutter, as well as utilities for managing changes
  # See `:help gitsigns` to understand what the configuration keys do
  # https://nix-community.github.io/nixvim/plugins/gitsigns/index.html
  plugins.gitsigns = {
    enable = true;
    settings = {
      signs = {
        add = {
          text = "+";
        };
        change = {
          text = "~";
        };
        delete = {
          text = "_";
        };
        topdelete = {
          text = "‾";
        };
        changedelete = {
          text = "~";
        };
      };
    };
  };

  keymaps = [
    {
      mode = "n";
      key = "]h";
      action.__raw = ''
        function()
          require('gitsigns').nav_hunk 'next'
        end
      '';
      options = {
        desc = "Next git [h]unk";
      };
    }
    {
      mode = "n";
      key = "[h";
      action.__raw = ''
        function()
          require('gitsigns').nav_hunk 'prev'
        end
      '';
      options = {
        desc = "Previous git [h]unk";
      };
    }

    {
      mode = "v";
      key = "<leader>gs";
      action.__raw = ''
        function()
          require('gitsigns').stage_hunk { vim.fn.line '.', vim.fn.line 'v' }
        end
      '';
      options = {
        desc = "[g]it [s]tage selected lines";
      };
    }
    {
      mode = "v";
      key = "<leader>gr";
      action.__raw = ''
        function()
          require('gitsigns').reset_hunk { vim.fn.line '.', vim.fn.line 'v' }
        end
      '';
      options = {
        desc = "[g]it [r]eset selected lines";
      };
    }
    {
      mode = "n";
      key = "<leader>gs";
      action.__raw = "require('gitsigns').stage_hunk";
      options = {
        desc = "[g]it [s]tage hunk";
      };
    }
    {
      mode = "n";
      key = "<leader>gr";
      action.__raw = "require('gitsigns').reset_hunk";
      options = {
        desc = "[g]it [r]eset hunk";
      };
    }
    {
      mode = "n";
      key = "<leader>gS";
      action.__raw = "require('gitsigns').stage_buffer";
      options = {
        desc = "[g]it [S]tage buffer";
      };
    }
    {
      mode = "n";
      key = "<leader>gR";
      action.__raw = "require('gitsigns').reset_buffer";
      options = {
        desc = "[g]it [R]eset buffer";
      };
    }
    {
      mode = "n";
      key = "<leader>gp";
      action.__raw = "require('gitsigns').preview_hunk";
      options = {
        desc = "[g]it [p]review hunk";
      };
    }
    {
      mode = "n";
      key = "<leader>gi";
      action.__raw = "require('gitsigns').preview_hunk_inline";
      options = {
        desc = "[g]it preview hunk [i]nline";
      };
    }
    {
      mode = "n";
      key = "<leader>gb";
      action.__raw = "require('gitsigns').blame_line";
      options = {
        desc = "[g]it [b]lame line";
      };
    }
    {
      mode = "n";
      key = "<leader>gB";
      action.__raw = "require('gitsigns').toggle_current_line_blame";
      options = {
        desc = "[g]it toggle line [B]lame";
      };
    }
  ];
}
