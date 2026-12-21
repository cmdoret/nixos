{
  inputs,
  pkgs,
  lib,
  host,
  config,
  ...
}: let
  inherit (import ../../hosts/${host}/variables.nix) vimLineTheme;
in {
  imports = [inputs.nvf.homeModules.default];

  programs.nvf = {
    enable = true;

    settings.vim = {
      lsp.enable = true;
      vimAlias = true;
      viAlias = true;
      withNodeJs = true;
      lineNumberMode = "relNumber";
      enableLuaLoader = true;
      preventJunkFiles = true;
      options = {
        tabstop = 4;
        shiftwidth = 2;
        wrap = false;

        # Fold behavior
        foldenable = true;
        foldlevel = 99;
        foldlevelstart = 99;
        foldcolumn = "1";
        foldtext = "";
        fillchars = "foldclose:›,foldopen:⌄,foldsep: ,foldinner: ,fold: ";

      };

      clipboard = {
        enable = true;
        registers = "unnamedplus";
        providers = {
          wl-copy.enable = true;
          xsel.enable = true;
        };
      };

      assistant = {
        copilot = {
          enable = false;
          cmp.enable = false;
        };
        codecompanion-nvim.enable = true;
      };
      maps = {
        normal = {
          "<C-n>" = {
            action = "<CMD>Neotree toggle<CR>";
            silent = false;
          };
        };
        terminal = {
          "<C-x>" = {
            action = "<C-\\><C-n>";
            silent = false;
            desc = "Exit terminal mode";
          };
        };
      };

      diagnostics = {
        enable = true;
        config = {
          signs = {
            text = lib.generators.mkLuaInline ''
            {
              [vim.diagnostic.severity.ERROR] = "",
              [vim.diagnostic.severity.WARN] = "",
            }
            '';
          };
          float = {
            border = ["╭" "─" "╮" "│" "╯" "─" "╰" "│" ];
          };
          underline = true;
        };
      };

      extraPlugins = {
        nvim-spectre = {
          package = pkgs.vimPlugins.nvim-spectre;
          setup = "require('spectre').setup {}";
        };
      };
      keymaps = [
        {
          key = "<tab>";
          mode = ["n"];
          action = ":bnext<CR>";
          desc = "next buffer";
        }
        {
          key = "<S-tab>";
          mode = ["n"];
          action = ":bprevious<CR>";
          desc = "previous buffer";
        }
        # Workaround to avoid maximizing filetree buffer when closing last pane
        {
          key = "<leader>w";
          mode = ["n"];
          action = ":bprevious | :bdelete #<CR>";
          desc = "close buffer";
        }
        # No clipboard override when pressing s, c, x or Del.
        {
          key = "s";
          action = "\"_s";
          mode = ["n" "v"];
        }
        {
          key = "S";
          action = "\"_S";
          mode = ["n" "v"];
        }
        
        {
          key = "x";
          action = "\"_x";
          mode = ["n" "v"];
        }
        {
          key = "X";
          action = "\"_x";
          mode = ["n" "v"];
        }
        {
          key = "c";
          action = "\"_c";
          mode = ["n" "v"];
        }
        {
          key = "C";
          action = "\"_c";
          mode = ["n" "v"];
        }
        {
          key = "<Del>";
          action = "\"_x";
          mode = ["n" "v"];
        }
        # No clipboard override when pasting in visual mode (paste and yank again)            
        {
          key = "p";
          action = "pgvy";
          mode = ["v"];
        }
        {
          key = "jk";
          mode = ["i"];
          action = "<ESC>";
          desc = "Exit insert mode";
        }
        {
          key = "<leader>nh";
          mode = ["n"];
          action = ":nohl<CR>";
          desc = "Clear search highlights";
        }
        {
          key = "<leader>ff";
          mode = ["n"];
          action = "<cmd>Telescope find_files<cr>";
          desc = "Search files by name";
        }
        {
          key = "<leader>fw";
          mode = ["n"];
          action = "<cmd>Telescope live_grep<cr>";
          desc = "Search files by contents";
        }
        {
          key = "<M-v>";
          mode = ["n"];
          action = "<cmd>ToggleTerm direction=vertical<cr>";
          desc = "toggle vertical terminal.";
        }
        {
          key = "<M-h>";
          mode = ["n"];
          action = "<cmd>ToggleTerm direction=horizontal<cr>";
          desc = "toggle horizontal terminal.";
        }
        {
          key = "<M-i>";
          mode = ["n"];
          action = "<cmd>ToggleTerm direction=float<cr>";
          desc = "toggle floating terminal.";
        }
        {
          key = "<C-h>";
          mode = ["n"];
          action = "<C-W><Left>";
          desc = "window left";
        }
        {
          key = "<C-j>";
          mode = ["n"];
          action = "<C-w><Down>";
          desc = "window down";
        }
        {
          key = "<C-k>";
          mode = ["n"];
          action = "<C-w><Up>";
          desc = "window up";
        }
        {
          key = "<C-l>";
          mode = ["n"];
          action = "<C-w><Right>";
          desc = "window right";
        }
        {
          key = "<C-h>";
          mode = ["i"];
          action = "<Left>";
          desc = "Move left in insert mode";
        }
        {
          key = "<C-j>";
          mode = ["i"];
          action = "<Down>";
          desc = "Move down in insert mode";
        }
        {
          key = "<C-k>";
          mode = ["i"];
          action = "<Up>";
          desc = "Move up in insert mode";
        }
        {
          key = "<C-l>";
          mode = ["i"];
          action = "<Right>";
          desc = "Move right in insert mode";
        }
        {
          key = "gd";
          mode = "n";
          action = "<cmd>lua vim.lsp.buf.definition()<CR>";
          desc = "Go to definition";
        }
        {
          key = "gD";
          mode = "n";
          action = "<cmd>lua vim.lsp.buf.declaration()<CR>";
          desc = "Go to declaration";
        }
        {
          key = "gr";
          mode = "n";
          action = "<cmd>lua vim.lsp.buf.references()<CR>";
          desc = "Go to references";
        }
        {
          key = "<leader>dj";
          mode = ["n"];
          action = "<cmd>Lspsaga diagnostic_jump_next<CR>";
          desc = "Go to next diagnostic";
        }
        {
          key = "<leader>dk";
          mode = ["n"];
          action = "<cmd>Lspsaga diagnostic_jump_prev<CR>";
          desc = "Go to previous diagnostic";
        }
        {
          key = "<leader>dl";
          mode = ["n"];
          action = "<cmd>Lspsaga show_line_diagnostics<CR>";
          desc = "Show diagnostic details";
        }
        {
          key = "<leader>dt";
          mode = ["n"];
          action = "<cmd>Trouble diagnostics toggle<cr>";
          desc = "Toggle diagnostics list";
        }
        {
          key = "<leader>sw";
          mode = ["n"];
          action = "<cmd>lua require('spectre').open_visual({select_word=true})<CR>";
          desc = "Search current word.";
        }
        {
          key = "<leader>sw";
          mode = ["v"];
          action = "<cmd>lua require('spectre').open_visual()<CR>";
          desc = "Search current word.";
        }
        {
          key = "<leader>be";
          mode = ["v"];
          action = "c<c-r>=system('base64 --wrap=0', @\")<cr><esc>";
          desc = "Base64 Encode";
        }
        {
          key = "<leader>bd";
          mode = ["v"];
          action = "c<c-r>=system('base64 --wrap=0 -d', @\")<cr><esc>";
          desc = "Base64 decode (text)";
        }
        {
          key = "<leader>bx";
          mode = ["v"];
          action = "c<c-r>=system('base64 --wrap=0 -d | xxd', @\")<cr><esc>";
          desc = "Base64 decode → hex (binary-safe)";
        }
      ];

      telescope.enable = true;

      spellcheck = {
        enable = true;
        languages = ["en"];
        programmingWordlist.enable = false;
      };

      lsp = {
        formatOnSave = false;
        lspkind.enable = false;
        lightbulb.enable = false;
        lspsaga.enable = false;
        trouble.enable = true;
        lspSignature.enable = true;
        otter-nvim.enable = false;
        nvim-docs-view.enable = false;
      };

      languages = {
        enableFormat = true;
        enableTreesitter = true;
        enableExtraDiagnostics = true;
        clang.enable = true;
        css = {
          enable = false;
          format.type = ["prettier"];
        };
        go = {
          enable = true;
          lsp.enable = true;
        };
        html.enable = true;
        lua.enable = true;
        markdown.enable = true;
        nix.enable = true;
        nu.enable = true;
        python.enable = true;
        rust = {
          enable = true;
        };
        typescript = {
          enable = true;
          lsp.enable = true;
          format.type = ["prettier"];
          extensions.ts-error-translator.enable = true;
        };
        typst.enable = true;
        zig.enable = true;
      };
      visuals = {
        nvim-web-devicons.enable = true;
        nvim-cursorline.enable = true;
        cinnamon-nvim.enable = true;
        fidget-nvim.enable = true;
        highlight-undo.enable = true;
        indent-blankline.enable = true;
        rainbow-delimiters.enable = true;
      };

      statusline.lualine = {
        enable = true;
        setupOpts.options.theme = lib.mkForce "${vimLineTheme}";
      };
      autopairs.nvim-autopairs.enable = true;
      autocomplete.nvim-cmp.enable = true;
      snippets.luasnip.enable = true;
      tabline.nvimBufferline.enable = true;
      treesitter = {
        enable = true;
        context.enable = false;
        fold = true;
      };
      binds = {
        whichKey.enable = true;
        cheatsheet.enable = true;
      };
      git = {
        enable = true;
        gitsigns.enable = true;
        gitsigns.codeActions.enable = false;
      };
      projects.project-nvim.enable = true;
      dashboard.dashboard-nvim.enable = false;
      filetree.neo-tree.enable = true;
      filetree.neo-tree.setupOpts.auto_clean_after_session_restore = true;
      notify = {
        nvim-notify.enable = true;
        nvim-notify.setupOpts.background_colour = "#${config.lib.stylix.colors.base01}";
      };
      utility = {
        preview.markdownPreview.enable = true;
        ccc.enable = false;
        vim-wakatime.enable = false;
        icon-picker.enable = true;
        surround = {
          enable = true;
          useVendoredKeybindings = false;
        };
        diffview-nvim.enable = true;
        motion = {
          hop.enable = false;
          leap = {
            enable = true;
            mappings = {
              leapBackwardTill = "zk";
              leapBackwardTo = "zK";
              leapForwardTill = "zj";
              leapForwardTo = "zJ";
              leapFromWindow = "zw";
            };
          };
          precognition.enable = false;
        };
        images = {
          image-nvim.enable = false;
        };
      };
      terminal = {
        toggleterm = {
          enable = true;
          lazygit.enable = true;
        };
      };
      ui = {
        borders.enable = true;
        noice.enable = true;
        colorizer.enable = true;
        illuminate.enable = true;
        smartcolumn = {
          enable = true;
        };
        fastaction.enable = true;
      };

      session = {
        nvim-session-manager.enable = false;
      };
      comments = {
        comment-nvim.enable = true;
      };
      luaConfigRC.foldtext = ''
        function _G.custom_foldtext()
          local ok, chunks = pcall(vim.treesitter.foldtext)
          if not ok or type(chunks) ~= "table" then
            -- no treesitter parser: fall back to the raw first line
            chunks = { { vim.fn.getline(vim.v.foldstart), "Folded" } }
          end
          local count = vim.v.foldend - vim.v.foldstart + 1
          chunks[#chunks + 1] = { ("  ↙ %d"):format(count), "Comment" }
          return chunks
        end
        vim.o.foldtext = "v:lua.custom_foldtext()"
      '';
    };
  };

  # Source custom Lua explicitly
  home.file.".config/nvim/init.lua" = {
    text = ''
      vim.notify("Main init.lua loaded", vim.log.levels.INFO)
      pcall(require, "custom.init")
    '';
  };

  home.file.".config/nvim/lua/custom/init.lua" = {
    text = ''
      -- Debug notification
      vim.notify("Custom Lua loaded", vim.log.levels.INFO)
      -- Diagnostics configuration (fallback)
      vim.diagnostic.config({
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true
      })
    '';
  };
}
