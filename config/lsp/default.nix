{
  pkgs,
  lib,
  config,
  ...
}:

with lib;

let
  cfg = config.my.options.lsp;
in
{
  options.my.options.lsp = {
    full = mkEnableOption "";
  };

  config = {
    # Useful status updates for LSP.
    # https://nix-community.github.io/nixvim/plugins/fidget/index.html
    plugins.fidget = {
      enable = true;
      settings = {
        notification.window = {
          winblend = 0;
          # border = [ "╔" "═" "╗" "║" "╝" "═" "╚" "║" ];
          border = [
            "╭"
            "─"
            "╮"
            "│"
            "╯"
            "─"
            "╰"
            "│"
          ];
        };
      };
    };

    # https://nix-community.github.io/nixvim/NeovimOptions/index.html?highlight=extraplugi#extraplugins
    # extraPlugins = with pkgs.vimPlugins; [
    # 	# NOTE: This is where you would add a vim plugin that is not implemented in Nixvim, also see extraConfigLuaPre below
    # 	#
    # 	# TODO: Add luvit-meta when Nixos package is added
    # ];

    # https://nix-community.github.io/nixvim/NeovimOptions/autoGroups/index.html
    autoGroups = {
      "kickstart-lsp-attach" = {
        clear = true;
      };
    };

    # https://nix-community.github.io/nixvim/plugins/lsp/index.html
    plugins.lsp = {
      enable = true;

      # Enable the following language servers
      #  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
      #
      #  Add any additional override configuration in the following tables. Available keys are:
      #  - cmd: Override the default command used to start the server
      #  - filetypes: Override the default list of associated filetypes for the server
      #  - capabilities: Override fields in capabilities. Can be used to disable certain LSP features.
      #  - settings: Override the default settings passed when initializing the server.
      #        For example, to see the options for `lua_ls`, you could go to: https://luals.github.io/wiki/settings/
      # See `https://nix-community.github.io/nixvim/plugins/lsp` for a list of pre-configured LSPs
      servers = {
        clangd.enable = cfg.full; # C, C++
        rust_analyzer = {
          enable = cfg.full; # Rust
          installCargo = true;
          installRustc = true;
        };
        gopls.enable = cfg.full; # Go
        pyright.enable = cfg.full; # Python

        hls = {
          enable = cfg.full; # Haskell
          installGhc = true;
        };
        bashls.enable = true; # Bash
        lua_ls = {
          enable = cfg.full; # Lua
          settings = {
            completion = {
              callSnippet = "Replace";
            };
            diagnostics = {
              disable = [
                "missing-fields"
                "undefined-global"
              ];
            };
          };
        };

        # # Too heavy to be used
        # kotlin_language_server = {
        #   enable = cfg.full;
        #
        #   extraOptions = {
        #     handlers = {
        #       # Never run diagnostics as the environment is too complicated to be properly diagnosed.
        #       # Rely on gradlew checks and compilations for diagnostics
        #       # Use kotlin_language_server only for formatting
        #       "textDocument/publishDiagnostics" = {
        #         __raw = "function() end";
        #       };
        #     };
        #   };
        # };

        jsonls.enable = true;
        yamlls.enable = true;

        cssls.enable = cfg.full; # CSS
        html.enable = cfg.full;
        ts_ls.enable = cfg.full; # Javascript, Typescript
        vue_ls.enable = cfg.full; # Vue

        marksman.enable = true; # Markdown

        nixd.enable = true; # Nix

        texlab.enable = cfg.full; # LaTeX
        tinymist.enable = cfg.full; # Typst
      };

      keymaps = {
        # Diagnostic keymaps
        diagnostic = {
          "<leader>q" = {
            mode = "n";
            action = "setloclist";
            desc = "Open diagnostic [Q]uickfix list";
          };
        };

        extra = [
          # Jump to the definition of the word under your cusor.
          #  This is where a variable was first declared, or where a function is defined, etc.
          #  To jump back, press <C-t>.
          {
            mode = "n";
            key = "gd";
            action.__raw = "require('telescope.builtin').lsp_definitions";
            options = {
              desc = "LSP: [G]oto [D]efinition";
            };
          }
          # Find references for the word under your cursor.
          {
            mode = "n";
            key = "gr";
            action.__raw = "require('telescope.builtin').lsp_references";
            options = {
              desc = "LSP: [G]oto [R]eferences";
            };
          }
          # Jump to the implementation of the word under your cursor.
          #  Useful when your language has ways of declaring types without an actual implementation.
          {
            mode = "n";
            key = "gI";
            action.__raw = "require('telescope.builtin').lsp_implementations";
            options = {
              desc = "LSP: [G]oto [I]mplementation";
            };
          }
          # Jump to the type of the word under your cursor.
          #  Useful when you're not sure what type a variable is and you want to see
          #  the definition of its *type*, not where it was *defined*.
          {
            mode = "n";
            key = "<leader>D";
            action.__raw = "require('telescope.builtin').lsp_type_definitions";
            options = {
              desc = "LSP: Type [D]efinition";
            };
          }
          # Fuzzy find all the symbols in your current document.
          #  Symbols are things like variables, functions, types, etc.
          {
            mode = "n";
            key = "<leader>ds";
            action.__raw = "require('telescope.builtin').lsp_document_symbols";
            options = {
              desc = "LSP: [D]ocument [S]ymbols";
            };
          }
          # Fuzzy find all the symbols in your current workspace.
          #  Similar to document symbols, except searches over your entire project.
          {
            mode = "n";
            key = "<leader>ws";
            action.__raw = "require('telescope.builtin').lsp_dynamic_workspace_symbols";
            options = {
              desc = "LSP: [W]orkspace [S]ymbols";
            };
          }
          {
            mode = "n";
            key = "+d";
            action.__raw = "function() vim.diagnostic.jump({ count = 1, float = true }) end";
            options = {
              desc = "Next diagnostic";
            };
          }
          {
            mode = "n";
            key = "èd";
            action.__raw = "function() vim.diagnostic.jump({ count = -1, float = true }) end";
            options = {
              desc = "Previous diagnostic";
            };
          }
        ];

        lspBuf = {
          # Rename the variable under your cursor.
          #  Most Language Servers support renaming across files, etc.
          "<leader>rn" = {
            action = "rename";
            desc = "LSP: [R]e[n]ame";
          };
          # Execute a code action, usually your cursor needs to be on top of an error
          # or a suggestion from your LSP for this to activate.
          "<leader>ca" = {
            mode = [
              "n"
              "x"
            ];
            action = "code_action";
            desc = "LSP: [C]ode [A]ction";
          };
          # WARN: This is not Goto Definition, this is Goto Declaration.
          #  For example, in C this would take you to the header.
          "gD" = {
            action = "declaration";
            desc = "LSP: [G]oto [D]eclaration";
          };
        };
      };

      # dartls is NOT listed in servers above: flutter-tools starts and owns it.
      # Enabling both would attach two clients to every Dart buffer.

      # This function gets run when an LSP attaches to a particular buffer.
      #   That is to say, every time a new file is opened that is associated with
      #   an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
      #   function will be executred to configure the current buffer
      # NOTE: This is an example of an attribute that takes raw lua
      onAttach = ''
        -- NOTE: Remember that Lua is a real programming language, and as such it is possible
        -- to define small helper and utility functions so you don't have to repeat yourself.
        --
        -- In this case, we create a function that lets us more easily define mappings specific
        -- for LSP related items. It sets the mode, buffer and description for us each time.
        local map = function(keys, func, desc)
          vim.keymap.set('n', keys, func, { buffer = bufnr, desc = 'LSP: ' .. desc })
        end

        -- The following two autocommands are used to highlight references of the
        -- word under the cursor when your cursor rests there for a little while.
        --    See `:help CursorHold` for information about when this is executed
        --
        -- When you move your cursor, the highlights will be cleared (the second autocommand).
        if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight) then
          local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
          vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
        	buffer = bufnr,
        	group = highlight_augroup,
        	callback = vim.lsp.buf.document_highlight,
          })

          vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
        	buffer = bufnr,
        	group = highlight_augroup,
        	callback = vim.lsp.buf.clear_references,
          })

          vim.api.nvim_create_autocmd('LspDetach', {
        	group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
        	callback = function(event2)
        	  vim.lsp.buf.clear_references()
        	  vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
        	end,
          })
        end

        -- The following autocommand is used to enable inlay hints in your
        -- code, if the language server you are using supports them
        --
        -- This may be unwanted, since they displace some of your code
        if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint) then
          map('<leader>th', function()
        	vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf })
          end, '[T]oggle Inlay [H]ints')
        end
      '';
    };

    # https://nix-community.github.io/nixvim/plugins/flutter-tools/index.html
    plugins.flutter-tools = mkIf cfg.full {
      enable = true;
      settings = {
        lsp = {
          capabilities.__raw = "require('blink.cmp').get_lsp_capabilities()";
        };
      };
    };

    # flutter-tools would otherwise prepend its own pinned Flutter
    # SDK to nvim's PATH, shadowing the per-project dart/flutter that devenv or
    # the project flake puts on PATH. Disabling it makes the project SDK win.
    dependencies.flutter.enable = mkIf cfg.full false;
  };
}
