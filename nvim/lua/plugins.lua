local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable", -- latest stable release
    "https://github.com/folke/lazy.nvim.git",
    lazypath
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    "tanvirtin/monokai.nvim",           -- colorschemes
    {
        'xiyaowong/transparent.nvim',
        lazy = false,
        priority = 1000,
        config = function()
            require("config.transparent")
        end,
    },
    -- "nvim-lua/plenary.nvim",            -- pre defined lua modules // dependency_file for telescope
    {
        'nvim-telescope/telescope.nvim',
        dependencies = {
            'nvim-lua/plenary.nvim',
            'nvim-lua/popup.nvim',
            'nvim-telescope/telescope-media-files.nvim',
        },
        config = function ()
            require("config.telescope")
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        build = ":TSUpdate",
        lazy = false,
        config = function()
            require("config.nvim-treesitter")
        end,
    },
    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        opts = function ()
            return require("config.snacks")
        end
    },
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {},
    },
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            'nvim-lua/plenary.nvim',
            'nvim-tree/nvim-web-devicons',
            'MunifTanjim/nui.nvim',
        },
        opts = function()
            return require("config.neotree")
        end,
    },
    {
        'Crysthamus/nvim-file-operations',
        dependencies = {
            "nvim-neo-tree/neo-tree.nvim",
        },
        config = function ()
            require("nvim-file-operations").setup()
        end,
    },
    {
        'lewis6991/gitsigns.nvim',
        opts = {},
    },
    {
        "nvim-tree/nvim-web-devicons",
        opts = {},
    },
    {
        'romgrk/barbar.nvim',
        init = function ()
            vim.g.barbar_auto_setup = false
        end,
        opts = {
            animation = true,
            -- insert_at_start = true,
        },
        tabline = {
            [[%#TabLineSel#%t\ %m%r%h%#TabLine#]]
        },
       -- version = '^1.0.0'
    },
    {
        "lukas-reineke/indent-blankline.nvim",                  -- indent lines
        main = "ibl",
        config = function ()
            require("config.ibl")
        end,
    },
    {
        "m4xshen/autoclose.nvim",       -- for bracket auto closing
        opts = {
            -- don't pair ' in Rust, it breaks lifetimes like <'a>
            keys = { ["'"] = { escape = true, close = true, pair = "''", disabled_filetypes = { "rust" } } },
        },
    },
    -- colorschemes
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = {},
    },
	-- Vscode-like pictograms
	{
		"onsails/lspkind.nvim",
		event = { "VimEnter" },
	},
	-- Auto-completion engine
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			"lspkind.nvim",
			"hrsh7th/cmp-nvim-lsp",             -- lsp auto-completion
			"saadparwaiz1/cmp_luasnip",         -- snippet auto-completion
			"hrsh7th/cmp-buffer",               -- buffer auto-completion
			"hrsh7th/cmp-path",                 -- path auto-completion
			"hrsh7th/cmp-cmdline",              -- cmdline auto-completion
		},
		config = function()
			require("config.nvim-cmp")
		end,
	},
	-- Code snippet engine
	{
		"L3MON4D3/LuaSnip",
		version = "v2.*",
        build = "make install_jsregexp"
	},
    -- LSP manager
    {
        "mason-org/mason.nvim",
    },
    {
        "mason-org/mason-lspconfig.nvim",
    },
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "mason-org/mason.nvim",
            "mason-org/mason-lspconfig.nvim",
        },
    },

    -- Rust Plugins (Lets Get Rusty)
    {
        'mrcjkb/rustaceanvim',
        version = '^9', -- Recommended
        lazy = false, -- This plugin is already lazy
        ft = "rust",
    },
--    {
--        'saecki/crates.nvim',
--        ft = { "toml" },
--        config = function()
--            require("crates").setup {
--                completion = {
--                    cmp = {
--                        enabled = true 
--                    },
--                },
--            }
--            require("cmp").setup.buffer ({
--                sources = ({ name = "crates" })
--            })
--       end
--    },
    {
        'saecki/crates.nvim',
        event = { "BufRead Cargo.toml" },
        config = function()
            require('crates').setup({
                lsp = { enabled = true, completion = true, hover = true, actions = true },
            })
        end,
    },

    -- LSP progress (shows when rust-analyzer is still indexing)
    {
        'j-hui/fidget.nvim',
        opts = {},
    },

    -- Diagnostics / symbols list. Prefix is <leader>t because <leader>x is save and quit
    {
        'folke/trouble.nvim',
        cmd = "Trouble",
        opts = {},
        keys = {
            { "<leader>tt", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (project)" },
            { "<leader>tb", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Diagnostics (buffer)" },
            { "<leader>ts", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols" },
            { "<leader>tl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", desc = "LSP definitions/references" },
            { "<leader>tq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix list" },
        },
    },

    {
        'numToStr/Comment.nvim',
        dependencies={
            'JoosepAlviste/nvim-ts-context-commentstring',
        },
        config = function ()
            require("config.comment")
        end
    },

    {
        'vyfor/cord.nvim'
    },
})
