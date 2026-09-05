{
  plugins = {
    treesitter = {
      enable = true;

      # highlight and indent are native nvim-treesitter (main branch) options.
      # The old settings.{highlight,indent} path is the deprecated master branch.
      highlight = {
        enable = true;
        disable = [ "scss" ];
      };

      indent.enable = true;
    };

    treesitter-textobjects = {
      enable = true;
      settings = {
        select = {
          lookahead = true;
        };
        move = {
          set_jumps = true;
        };
      };
    };
  };

  keymaps = [
    {
      mode = [
        "n"
        "x"
        "o"
      ];
      key = "+f";
      action.__raw = "function() require('nvim-treesitter-textobjects.move').goto_next_start('@function.outer', 'textobjects') end";
      options = {
        desc = "next function start";
      };
    }
    {
      mode = [
        "n"
        "x"
        "o"
      ];
      key = "èf";
      action.__raw = "function() require('nvim-treesitter-textobjects.move').goto_previous_start('@function.outer', 'textobjects') end";
      options = {
        desc = "previous function start";
      };
    }
    {
      mode = [
        "n"
        "x"
        "o"
      ];
      key = "+c";
      action.__raw = "function() require('nvim-treesitter-textobjects.move').goto_next_start('@class.outer', 'textobjects') end";
      options = {
        desc = "next class start";
      };
    }
    {
      mode = [
        "n"
        "x"
        "o"
      ];
      key = "èc";
      action.__raw = "function() require('nvim-treesitter-textobjects.move').goto_previous_start('@class.outer', 'textobjects') end";
      options = {
        desc = "previous class start";
      };
    }
    {
      mode = [
        "n"
        "x"
        "o"
      ];
      key = "+a";
      action.__raw = "function() require('nvim-treesitter-textobjects.move').goto_next_start('@parameter.inner', 'textobjects') end";
      options = {
        desc = "next parameter";
      };
    }
    {
      mode = [
        "n"
        "x"
        "o"
      ];
      key = "èa";
      action.__raw = "function() require('nvim-treesitter-textobjects.move').goto_previous_start('@parameter.inner', 'textobjects') end";
      options = {
        desc = "previous parameter";
      };
    }

    {
      mode = [
        "x"
        "o"
      ];
      key = "af";
      action.__raw = "function() require('nvim-treesitter-textobjects.select').select_textobject('@function.outer', 'textobjects') end";
      options = {
        desc = "a function";
      };
    }
    {
      mode = [
        "x"
        "o"
      ];
      key = "if";
      action.__raw = "function() require('nvim-treesitter-textobjects.select').select_textobject('@function.inner', 'textobjects') end";
      options = {
        desc = "inner function";
      };
    }
    {
      mode = [
        "x"
        "o"
      ];
      key = "ac";
      action.__raw = "function() require('nvim-treesitter-textobjects.select').select_textobject('@class.outer', 'textobjects') end";
      options = {
        desc = "a class";
      };
    }
    {
      mode = [
        "x"
        "o"
      ];
      key = "ic";
      action.__raw = "function() require('nvim-treesitter-textobjects.select').select_textobject('@class.inner', 'textobjects') end";
      options = {
        desc = "inner class";
      };
    }
    {
      mode = [
        "x"
        "o"
      ];
      key = "aa";
      action.__raw = "function() require('nvim-treesitter-textobjects.select').select_textobject('@parameter.outer', 'textobjects') end";
      options = {
        desc = "a parameter";
      };
    }
    {
      mode = [
        "x"
        "o"
      ];
      key = "ia";
      action.__raw = "function() require('nvim-treesitter-textobjects.select').select_textobject('@parameter.inner', 'textobjects') end";
      options = {
        desc = "inner parameter";
      };
    }
  ];
}
