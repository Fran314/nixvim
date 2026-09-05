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

  extraConfigLua = ''
    _G.MyGit = _G.MyGit or {}

    function _G.MyGit.stage(stage_tracked)
      local file = vim.api.nvim_buf_get_name(0)
      if file ~= "" and vim.fn.filereadable(file) == 1 then
        local dir = vim.fn.fnamemodify(file, ':h')
        vim.fn.system({ 'git', '-C', dir, 'ls-files', '--error-unmatch', '--', file })
        if vim.v.shell_error ~= 0 then
          vim.fn.system({ 'git', '-C', dir, 'add', '--', file })
          if vim.v.shell_error == 0 then
            require('gitsigns').refresh()
            if require('diffview.lib').get_current_view() then
              vim.cmd('DiffviewRefresh')
            end
            vim.notify('Staged new file: ' .. vim.fn.fnamemodify(file, ':t'))
          else
            vim.notify('Could not stage: ' .. file, vim.log.levels.ERROR)
          end
          return
        end
      end
      stage_tracked()
    end
  '';

  keymaps = [
    {
      mode = "n";
      key = "+h";
      action.__raw = ''
        function()
          if vim.wo.diff then
            local line = vim.fn.line('.')
            vim.cmd.normal { ']c', bang = true }
            if vim.fn.line('.') == line then
              vim.cmd.normal { 'gg', bang = true }
              vim.cmd.normal { ']c', bang = true }
            end
          else
            require('gitsigns').nav_hunk('next', { wrap = true })
          end
        end
      '';
      options = {
        desc = "next git hunk";
      };
    }
    {
      mode = "n";
      key = "èh";
      action.__raw = ''
        function()
          if vim.wo.diff then
            local line = vim.fn.line('.')
            vim.cmd.normal { '[c', bang = true }
            if vim.fn.line('.') == line then
              vim.cmd.normal { 'G', bang = true }
              vim.cmd.normal { '[c', bang = true }
            end
          else
            require('gitsigns').nav_hunk('prev', { wrap = true })
          end
        end
      '';
      options = {
        desc = "previous git hunk";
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
      action.__raw = ''
        function()
          _G.MyGit.stage(require('gitsigns').stage_hunk)
        end
      '';
      options = {
        desc = "[g]it [s]tage hunk (or new file)";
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
      action.__raw = ''
        function()
          _G.MyGit.stage(require('gitsigns').stage_buffer)
        end
      '';
      options = {
        desc = "[g]it [S]tage buffer (or new file)";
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
