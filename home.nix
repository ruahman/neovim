{ pkgs, ... }: {

  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    vimAlias = true;
    viAlias = true;

    version.enableNixpkgsReleaseCheck = false;

    nixpkgs.useGlobalPackages = true;

    clipboard.register = "unnamedplus";

    globals = {
      mapleader = " ";
      maplocalleader = " ";
      have_nerd_font = true;
    };

    opts = {
      number = true; # number line
      relativenumber = true; # enable relative numbers
      cursorline = true; # highlight the current line
      colorcolumn = "80"; # a color column at 80
      tabstop = 2; # insert space for tab
      shiftwidth = 2; # insert space for indent
      softtabstop = 2; # insert space when in insert
      expandtab = true; # expand tabs to space
      smarttab = true;
      smartindent = true;
      autoindent = true;
      spell = false;
      mouse = "a";
      showmode = false;
      undofile = true;
      ignorecase = true;
      smartcase = true;
      hlsearch = true;
      incsearch = true;
      syntax = "on";
      wrap = false;
      swapfile = false;
      backup = false;
      termguicolors = true;
      encoding = "utf-8";
      fileencoding = "utf-8";
    };

    colorschemes.nightfox.enable = true;

    dependencies.ripgrep.enable = true;
    dependencies.fd.enable = true;

    plugins = {

      web-devicons.enable = true; # file icons in the tree

      treesitter.enable = true;

      lsp = {
        enable = true;
        servers = {
          nil_ls.enable = true;
          lua_ls.enable = true;
          ts_ls.enable = true;
          oxlint.enable = true;
          pyright.enable = true;
          solargraph.enable = true;
          gopls.enable = true;
          zls.enable = true;
          ols.enable = true;
          clangd.enable = true;
          html.enable = true;
          cssls.enable = true;
        };
      };

      # rust lsp
      rustaceanvim.enable = true;

      # csharp lsp
      roslyn.enable = true;

      # autocomplet
      blink-cmp = {
        enable = true;
        settings = {
          sources.default = [
            "lsp"
            "path"
            "buffer"
          ];
        };
      };

      # breadcrum
      dropbar.enable = true;

      # show when lsp is loading
      fidget.enable = true;

      snacks = {
        enable = true;
        settings = {
          picker = {
            enabled = true;
            hidden = true; # like rg --hidden
            exclude = [
              "node_modules"
              ".git"
            ]; # like file_ignore_patterns
            sources.explorer = {
              hidden = true; # show dotfiles, like your neo-tree config
              ignored = true; # show gitignored files too
              layout.layout.position = "right";
            };
          };
          explorer = {
            enabled = true;
            replace_netrw = false; # leave directory handling to oil
          };
          dashboard = {
            enabled = true;
            preset = {
              header = ''
                                  _                           
                 _ __ _   _  __ _| |__  _ __ ___   __ _ _ __  
                | '__| | | |/ _` | '_ \| '_ ` _ \ / _` | '_ \ 
                | |  | |_| | (_| | | | | | | | | | (_| | | | |
                |_|   \__,_|\__,_|_| |_|_| |_| |_|\__,_|_| |_|'';
              keys = [
                {
                  icon = " ";
                  key = "r";
                  desc = "Recent Files";
                  action = ":lua Snacks.picker.recent()";
                }
                {
                  icon = "󰩈 ";
                  key = "q";
                  desc = "Quit";
                  action = ":qa";
                }
              ];
            };
            sections = [
              { section = "header"; }
              {
                icon = " ";
                title = "Recent Files";
                section = "recent_files";
                indent = 2;
                padding = 1;
              }
              {
                icon = " ";
                title = "Projects";
                section = "projects";
                indent = 2;
                padding = 1;
              }
              {
                section = "keys";
                gap = 1;
                padding = 1;
              }
            ];
          };
          lazygit = {
            enabled = true;
          };
          styles.lazygit = {
            width = 0.9; # 90% of the screen, same as your current setup
            height = 0.9;
          };
          terminal = {
            win = {
              position = "float";
              border = "rounded";
              width = 0.8;
              height = 0.8;
            };
          };
          indent = {
            enabled = true;
          };
          notifier = {
            enabled = true;
          };
        };
      };

      mini-ai.enable = true;
      mini-surround.enable = true;
      mini-move.enable = true;
      mini-jump.enable = true;
      mini-jump2d.enable = true;
      mini-tabline.enable = true; # manages buffers
      mini-statusline.enable = true; # lualine
      mini-files.enable = true; # top-left explorer

      oil.enable = true;

      harpoon = {
        enable = true;
        settings.settings = {
          save_on_toggle = true; # save the list when you close the menu
          sync_on_ui_close = true; # write marks to disk when the menu closes
        };
      };

      rainbow.enable = true;

      gitsigns = {
        enable = true;
        settings = {
          signs = {
            add.text = "▎";
            change.text = "▎";
            delete.text = "➤";
            topdelete.text = "➤";
            changedelete.text = "▎";
          };
        };
      };

      conform-nvim = {
        enable = true;
        autoInstall.enable = true; # installs stylua + nixfmt from nixpkgs

        settings = {
          formatters_by_ft = {
            lua = [ "stylua" ];
            nix = [ "nixfmt" ]; # or "alejandra" if you prefer that style
            python = [
              "ruff_format"
              "isort"
            ];
            javascript = [ "oxfmt" ];
            javascriptreact = [ "oxfmt" ];
            # typescript = [ "oxfmt" ];
            typescript = [ "prettier" ];
            # typescriptreact = [ "oxfmt" ];
            typescriptreact = [ "prettier" ];
            json = [ "jq" ];
            rust = [ "rustfmt" ];
            go = [
              "gofumpt"
              "goimports"
              "golines"
            ];
            zig = [ "zigfmt" ];
            cs = [ "csharpier" ];
            odin = [ "odinfmt" ];
          };

          format_on_save = {
            timeout_ms = 500;
            lsp_format = "fallback"; # use the LSP formatter if no conform formatter is set
          };
        };
      };

      lint = {
        enable = true;

        lintersByFt = {
          lua = [ "luacheck" ]; # same linter as your Lua config
          nix = [
            "statix"
            "deadnix"
          ];
          typescript = [ "oxlint" ];
          javascript = [ "oxlint" ];
          python = [
            "ruff"
            "mypy"
          ];
          go = [ "golangcilint" ];
          rust = [ "clippy" ];
          ruby = [ "rubocop" ];
        };

        autoInstall = {
          enable = true;
          # luacheck isn't a top-level package in nixpkgs, so point nixvim at it
          overrides.luacheck = pkgs.luajitPackages.luacheck;
        };

        # lint on open, after save, and when leaving insert mode
        autoCmd.event = [
          "BufReadPost"
          "BufWritePost"
          "InsertLeave"
        ];
      };

    };

    keymaps = [
      {
        mode = "n";
        key = "<leader>f";
        action.__raw = "function() Snacks.picker.files() end";
        options.desc = "Find files";
      }
      {
        mode = "n";
        key = "<leader>s";
        action.__raw = "function() Snacks.picker.lines() end";
        options.desc = "Search in current file";
      }
      {
        mode = "n";
        key = "<leader>b";
        action.__raw = "function() Snacks.picker.buffers() end";
        options.desc = "Buffers";
      }
      {
        mode = "n";
        key = "<leader>r";
        action.__raw = "function() Snacks.picker.grep() end";
        options.desc = "Live grep";
      }
      {
        mode = "n";
        key = "<leader>m";
        action.__raw = "function() Snacks.picker.marks() end";
        options.desc = "Marks";
      }
      {
        mode = "n";
        key = "<leader>e";
        action.__raw = ''
          function()
            Snacks.explorer()
          end
        '';
        options.desc = "File Explorer";
      }
      {
        mode = "n";
        key = "<leader>E";
        action.__raw = ''
          function()
            MiniFiles.open()
          end
        '';
        options.desc = "Open Mini File Explorer";
      }
      {
        mode = "n";
        key = "<leader>o";
        action.__raw = "function() require('oil').open() end";
        options.desc = "Open Oil file explorer";
      }
      {
        mode = "n";
        key = "<leader>g";
        action.__raw = "function() Snacks.picker.git_status() end";
        options.desc = "Git changed files";
      }
      {
        mode = "n";
        key = "<leader>l";
        action.__raw = "function() Snacks.lazygit() end";
        options.desc = "Lazygit";
      }
      {
        mode = [
          "n"
          "t"
        ];
        key = "<C-\\>";
        action.__raw = "function() Snacks.terminal.toggle() end";
        options.desc = "Toggle terminal";
      }
      {
        mode = "n";
        key = "<leader>x";
        action.__raw = "function() Snacks.picker.diagnostics() end";
        options.desc = "Diagnostics (workspace)";
      }
      {
        mode = "n";
        key = "gd";
        action.__raw = "function() Snacks.picker.lsp_definitions() end";
        options.desc = "Goto definition";
      }
      {
        mode = "n";
        key = "gr";
        action.__raw = "function() Snacks.picker.lsp_references() end";
        options = {
          desc = "References";
          nowait = true;
        };
      }
      {
        mode = "n";
        key = "gi";
        action.__raw = "function() Snacks.picker.lsp_implementations() end";
        options.desc = "Goto implementation";
      }
      {
        mode = "n";
        key = "gh";
        action.__raw = "function() vim.lsp.buf.hover({ border = 'rounded' }) end";
        options.desc = "LSP hover";
      }
      {
        mode = "n";
        key = "ge";
        action.__raw = "function() vim.diagnostic.open_float({ border = 'rounded' }) end";
        options.desc = "Show diagnostic";
      }
      {
        mode = "i";
        key = "<C-n>";
        action = "<Down>";
        options.desc = "Move down";
      }
      {
        mode = "i";
        key = "<C-p>";
        action = "<Up>";
        options.desc = "Move up";
      }
      {
        mode = "i";
        key = "<C-f>";
        action = "<Right>";
        options.desc = "Move right";
      }
      {
        mode = "i";
        key = "<C-b>";
        action = "<Left>";
        options.desc = "Move left";
      }
      {
        mode = "n";
        key = "<S-l>";
        action = "<cmd>bnext<CR>";
        options.desc = "Next buffer";
      }
      {
        mode = "n";
        key = "<S-h>";
        action = "<cmd>bprevious<CR>";
        options.desc = "Prev buffer";
      }
      {
        mode = "n";
        key = "gbd";
        action.__raw = "function() Snacks.bufdelete() end";
        options.desc = "Close buffer";
      }
      {
        mode = "n";
        key = "gbo";
        action.__raw = "function() Snacks.bufdelete.other() end";
        options.desc = "Close other buffers";
      }
      {
        mode = "n";
        key = "]c";
        action.__raw = ''
          function()
            if vim.wo.diff then
              vim.cmd.normal({ "]c", bang = true })
            else
              require("gitsigns").nav_hunk("next")
            end
          end
        '';
        options.desc = "Next git change";
      }
      {
        mode = "n";
        key = "[c";
        action.__raw = ''
          function()
            if vim.wo.diff then
              vim.cmd.normal({ "[c", bang = true })
            else
              require("gitsigns").nav_hunk("prev")
            end
          end
        '';
        options.desc = "Prev git change";
      }
      {
        mode = "n";
        key = "<leader>a";
        action.__raw = "function() require('harpoon'):list():add() end";
        options.desc = "Harpoon add file";
      }
      {
        mode = "n";
        key = "<leader>h";
        action.__raw = ''
          function()
            local harpoon = require("harpoon")
            harpoon.ui:toggle_quick_menu(harpoon:list())
          end
        '';
        options.desc = "Harpoon menu";
      }
      # {
      #   mode = "n";
      #   key = "<leader>1";
      #   action.__raw = "function() require('harpoon'):list():select(1) end";
      #   options.desc = "Harpoon file 1";
      # }
      # {
      #   mode = "n";
      #   key = "<leader>2";
      #   action.__raw = "function() require('harpoon'):list():select(2) end";
      #   options.desc = "Harpoon file 2";
      # }
      # {
      #   mode = "n";
      #   key = "<leader>3";
      #   action.__raw = "function() require('harpoon'):list():select(3) end";
      #   options.desc = "Harpoon file 3";
      # }
      # {
      #   mode = "n";
      #   key = "<leader>4";
      #   action.__raw = "function() require('harpoon'):list():select(4) end";
      #   options.desc = "Harpoon file 4";
      # }
      {
        mode = "n";
        key = "]h";
        action.__raw = "function() require('harpoon'):list():next() end";
        options.desc = "Harpoon next";
      }
      {
        mode = "n";
        key = "[h";
        action.__raw = "function() require('harpoon'):list():prev() end";
        options.desc = "Harpoon prev";
      }
    ];

    # plugins not packaged in nixpkgs/nixvim
    extraPlugins = [
      # copy @path#L5-10 references for AI agents (<leader>cf / <leader>cs)
      (pkgs.vimUtils.buildVimPlugin {
        name = "copy-context";
        src = pkgs.fetchFromGitHub {
          owner = "mpiannucci";
          repo = "copy-context";
          rev = "fa8d15fe7d5f110cfcee590e7447736dc802dae2";
          hash = "sha256-Kxi0y/YopEXzocvQwPL53neBUqLsP3vXsvpNQ8CzW3c=";
        };
      })
    ];

    extraConfigLuaPre = ''
      -- let root (or any session without Wayland vars) reach ruahman's clipboard
      if not vim.env.WAYLAND_DISPLAY then
        vim.env.WAYLAND_DISPLAY = "wayland-0"
        vim.env.XDG_RUNTIME_DIR = vim.env.XDG_RUNTIME_DIR or "/run/user/1000"
      end
    '';

    autoCmd = [
      {
        event = "TextYankPost";
        desc = "Highlight when yanking text";
        callback.__raw = "function() vim.hl.on_yank() end";
      }
    ];
  };
}
