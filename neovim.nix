{ config, pkgs, ... }:

let
  rasmus-nvim = pkgs.vimUtils.buildVimPlugin {
    pname = "rasmus-nvim";
    version = "git";
    src = pkgs.fetchFromGitHub {
      owner = "kvrohit";
      repo = "rasmus.nvim";
      rev = "main";
      hash = "sha256-MWc6zzMGZ6OceZGbx2qmuHe9FvIUXK1rtb+yIsfRokY=";
    };
  };
in
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    plugins = with pkgs.vimPlugins; [
      # Dependencies. The leader is set here so it is defined before any plugin keymap below.
      {
        plugin = plenary-nvim;
        type = "lua";
        config = ''
          vim.g.mapleader = " "
        '';
      }
      nui-nvim

      # --- Icons (used by bufferline, lualine, trouble, fzf-lua, ...) ---
      {
        plugin = nvim-web-devicons;
        type = "lua";
        config = ''
          require("nvim-web-devicons").setup({})
        '';
      }

      # --- Colorscheme: rasmus with pure black backgrounds ---
      {
        plugin = rasmus-nvim;
        type = "lua";
        config = ''
          vim.cmd([[
            colorscheme rasmus
            highlight Normal guibg=#000000
            highlight NormalNC guibg=#000000
            highlight NormalFloat guibg=#000000
            highlight SignColumn guibg=#000000
            highlight LineNr guibg=#000000
            highlight EndOfBuffer guibg=#000000
            highlight @type gui=NONE
            highlight @type.builtin gui=NONE
            highlight @type.qualifier gui=NONE
            highlight @storageclass gui=NONE
          ]])
        '';
      }

      # --- AsyncRun ---
      asyncrun-vim

      # --- Command line popup (noice) ---
      {
        plugin = nvim-notify;
        type = "lua";
        config = ''
          require("notify").setup({ background_colour = "#000000" })
        '';
      }
      {
        plugin = noice-nvim;
        type = "lua";
        config = ''
          require("noice").setup({
            lsp = {
              override = {
                ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
                ["vim.lsp.util.stylize_markdown"] = true,
              },
            },
            presets = {
              command_palette = true,
              long_message_to_split = true,
              lsp_doc_border = true,
            },
          })
        '';
      }

      # --- Completion (blink.cmp), also shows options while typing : commands ---
      {
        plugin = blink-cmp;
        type = "lua";
        config = ''
          require("blink.cmp").setup({
            keymap = {
              preset = "default",
              ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
              ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
              ["<CR>"] = { "accept", "fallback" },
            },
            completion = {
              -- Nothing is selected until you press Tab; selecting an item
              -- immediately replaces the typed text with it.
              list = { selection = { preselect = false, auto_insert = true } },
              documentation = { auto_show = true },
            },
            sources = {
              default = { "lsp", "path", "snippets", "buffer" },
            },
            cmdline = {
              enabled = true,
              keymap = { preset = "cmdline" },
              completion = {
                menu = { auto_show = true },
                list = { selection = { preselect = false, auto_insert = true } },
              },
            },
          })
        '';
      }

      # --- fzf ---
      {
        plugin = fzf-lua;
        type = "lua";
        config = ''
          require("fzf-lua").setup({})
          vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<CR>")
          vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<CR>")
          vim.keymap.set("n", "<leader>fb", "<cmd>FzfLua buffers<CR>")
          vim.keymap.set("n", "<leader>fh", "<cmd>FzfLua helptags<CR>")
        '';
      }

      # --- Grug far ---
      {
        plugin = grug-far-nvim;
        type = "lua";
        config = ''
          require("grug-far").setup({})
          vim.keymap.set({ "n", "v" }, "<leader>sr", "<cmd>GrugFar<CR>")
        '';
      }

      # --- mini.ai + mini.icons (snacks uses mini.icons) ---
      {
        plugin = mini-nvim;
        type = "lua";
        config = ''
          require("mini.ai").setup({})
          require("mini.icons").setup({})
        '';
      }

      # --- Bufferline ---
      {
        plugin = bufferline-nvim;
        type = "lua";
        config = ''
          vim.opt.termguicolors = true
          require("bufferline").setup({
            options = { show_buffer_icons = true },
          })
          vim.keymap.set("n", "<S-l>", "<cmd>BufferLineCycleNext<CR>")
          vim.keymap.set("n", "<S-h>", "<cmd>BufferLineCyclePrev<CR>")
        '';
      }

      # --- Harpoon (v2) ---
      {
        plugin = harpoon2;
        type = "lua";
        config = ''
          local harpoon = require("harpoon")
          harpoon:setup()
          vim.keymap.set("n", "<leader>H", function() harpoon:list():add() end)
          vim.keymap.set("n", "<leader>h", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)
          vim.keymap.set("n", "<leader>1", function() harpoon:list():select(1) end)
          vim.keymap.set("n", "<leader>2", function() harpoon:list():select(2) end)
          vim.keymap.set("n", "<leader>3", function() harpoon:list():select(3) end)
          vim.keymap.set("n", "<leader>4", function() harpoon:list():select(4) end)
        '';
      }

      # --- flash ---
      {
        plugin = flash-nvim;
        type = "lua";
        config = ''
          local flash = require("flash")
          flash.setup({})
          vim.keymap.set({ "n", "x", "o" }, "s", function() flash.jump() end)
          vim.keymap.set({ "n", "x", "o" }, "S", function() flash.treesitter() end)
        '';
      }

      # --- which-key ---
      {
        plugin = which-key-nvim;
        type = "lua";
        config = ''
          require("which-key").setup({})
        '';
      }

      # --- trouble ---
      {
        plugin = trouble-nvim;
        type = "lua";
        config = ''
          require("trouble").setup({})
          vim.keymap.set("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>")
          vim.keymap.set("n", "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>")
          vim.keymap.set("n", "<leader>xq", "<cmd>Trouble qflist toggle<CR>")
        '';
      }

      # --- conform ---
      {
        plugin = conform-nvim;
        type = "lua";
        config = ''
          require("conform").setup({
            formatters_by_ft = {
              c = { "clang-format" },
              cpp = { "clang-format" },
            },
          })
          vim.keymap.set({ "n", "v" }, "<leader>cf", function()
            require("conform").format({ lsp_format = "fallback" })
          end)
        '';
      }

      # --- lspconfig (inlay hints off) ---
      {
        plugin = nvim-lspconfig;
        type = "lua";
        config = ''
          local ok, blink = pcall(require, "blink.cmp")
          if ok then
            vim.lsp.config("*", { capabilities = blink.get_lsp_capabilities() })
          end

          vim.lsp.enable({ "clangd" })
          vim.lsp.inlay_hint.enable(false)

          vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(ev)
              local o = { buffer = ev.buf }
              vim.keymap.set("n", "gd", vim.lsp.buf.definition, o)
              vim.keymap.set("n", "gr", vim.lsp.buf.references, o)
              vim.keymap.set("n", "K", vim.lsp.buf.hover, o)
              vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, o)
              vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, o)
            end,
          })
        '';
      }

      # --- treesitter (grammars provided by Nix) ---
      {
        plugin = nvim-treesitter.withAllGrammars;
        type = "lua";
        config = ''
          vim.api.nvim_create_autocmd("FileType", {
            callback = function() pcall(vim.treesitter.start) end,
          })
        '';
      }

      # --- lualine ---
      {
        plugin = lualine-nvim;
        type = "lua";
        config = ''
          require("lualine").setup({
            options = { icons_enabled = true },
          })
        '';
      }

      # --- undotree ---
      {
        plugin = undotree;
        type = "lua";
        config = ''
          vim.keymap.set("n", "<leader>u", "<cmd>UndotreeToggle<CR>")
        '';
      }

      # --- lazygit ---
      {
        plugin = lazygit-nvim;
        type = "lua";
        config = ''
          vim.keymap.set("n", "<leader>gg", "<cmd>LazyGit<CR>")
        '';
      }

      # --- Toggleable terminals (same mechanism LazyVim uses: snacks.nvim) ---
      {
        plugin = snacks-nvim;
        type = "lua";
        config = ''
          local Snacks = require("snacks")
          Snacks.setup({
            scroll = { enabled = false },
            picker = { enabled = true },
            explorer = { enabled = true },
          })

          -- File tree explorer
          vim.keymap.set("n", "<leader>e", function() Snacks.explorer() end,
            { desc = "File explorer" })

          -- Bottom terminal: toggled with Ctrl-/ (Ctrl-_ is what most terminals send for it)
          local function term_bottom()
            Snacks.terminal(nil, {})
          end
          vim.keymap.set({ "n", "t" }, "<C-/>", term_bottom, { desc = "Toggle terminal (bottom)" })
          vim.keymap.set({ "n", "t" }, "<C-_>", term_bottom, { desc = "Toggle terminal (bottom)" })

          -- Right-hand terminal: toggled with Alt-/
          -- (the env var only makes snacks track it as a separate terminal from the bottom one)
          local function term_right()
            Snacks.terminal(nil, {
              env = { NVIM_TERM_SIDE = "right" },
              win = {
                position = "right",
                keys = {
                  hide_alt = { "<M-/>", "hide", mode = { "n", "t" }, desc = "Hide terminal" },
                },
              },
            })
          end
          vim.keymap.set({ "n", "t" }, "<M-/>", term_right, { desc = "Toggle terminal (right)" })

          -- Buffer deletion that keeps your window layout intact (as in LazyVim)
          vim.keymap.set("n", "<leader>bd", function() Snacks.bufdelete() end,
            { desc = "Delete buffer" })
          vim.keymap.set("n", "<leader>bo", function() Snacks.bufdelete.other() end,
            { desc = "Delete other buffers" })
        '';
      }
    ];

    # Options and keymaps (ported from the old init).
    initLua = pkgs.lib.mkBefore ''
      vim.g.mapleader = " "

      vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

      vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
      vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

      vim.keymap.set("n", "J", "mzJ`z")

      vim.keymap.set("n", "<C-d>", "<C-d>zz")
      vim.keymap.set("n", "<C-u>", "<C-u>zz")

      vim.keymap.set("n", "n", "nzzzv")
      vim.keymap.set("n", "N", "Nzzzv")

      vim.keymap.set("i", "<C-c>", "<Esc>")
      vim.keymap.set("n", "Q", "<nop>")
      vim.keymap.set("n", "<PageDown>", "<nop>")

      vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz")
      vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz")

      vim.keymap.set("n", "<leader>S", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
      vim.keymap.set("n", "<leader>s", [[:s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

      vim.keymap.set("i", "<C-b>", "<C-\\><C-O>db", { noremap = true })
      vim.keymap.set("i", "<C-f>", "<C-\\><C-O>de", { noremap = true })

      -- Toggle quickfix / location list
      vim.keymap.set("n", "<leader>co", function()
        if vim.fn.getqflist({ winid = 0 }).winid ~= 0 then
          vim.cmd.cclose()
        else
          vim.cmd.copen()
        end
      end, { silent = true, desc = "Toggle quickfix list" })

      vim.keymap.set("n", "<leader>lo", function()
        if vim.fn.getloclist(0, { winid = 0 }).winid ~= 0 then
          vim.cmd.lclose()
        else
          -- lopen errors when the window has no location list yet
          pcall(vim.cmd.lopen)
        end
      end, { silent = true, desc = "Toggle location list" })

      -- Ctrl-s saves (normal, insert, visual)
      vim.keymap.set({ "n" }, "<C-s>", "<cmd>write<CR>", { silent = true })

      -- Leader-| : new vertical split
      vim.keymap.set("n", "<leader>|", "<cmd>vsplit<CR>", { desc = "Split window right" })

      -- Ctrl-h/j/k/l : move between splits (also from terminal buffers)
      for key, dir in pairs({ h = "h", j = "j", k = "k", l = "l" }) do
        vim.keymap.set({ "n", "t" }, "<C-" .. key .. ">", "<cmd>wincmd " .. dir .. "<CR>",
          { desc = "Go to window " .. dir })
      end

      -- New vertical splits open on the right (and take focus)
      vim.opt.splitright = true

      vim.opt.clipboard = "unnamedplus"

      vim.opt.nu = true
      vim.opt.relativenumber = true
      vim.opt.tabstop = 4
      vim.opt.softtabstop = 4
      vim.opt.shiftwidth = 4
      vim.opt.expandtab = true
      vim.opt.smartindent = true
      vim.opt.wrap = true
      vim.opt.swapfile = false
      vim.opt.backup = false

      -- Persistent undo (Linux path; the Windows branch is dropped since this is Nix)
      local undodir = os.getenv("HOME") .. "/.local/share/nvim/undo"
      vim.fn.mkdir(undodir, "p")
      vim.opt.undodir = undodir
      vim.opt.undofile = true

      vim.opt.hlsearch = false
      vim.opt.incsearch = true
      vim.opt.scrolloff = 8
      vim.opt.signcolumn = "yes"
      vim.opt.isfname:append("@-@")
      vim.opt.cursorline = false
    '';
  };
}
