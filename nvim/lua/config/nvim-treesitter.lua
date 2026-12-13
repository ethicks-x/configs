local ts = require("nvim-treesitter")
ts.setup({})
ts.install({ "c", "cpp", "css", "python", "rust", "lua", "vim", "javascript", "typescript", "vimdoc", "html", "toml", "zig", "go", "gomod", "gosum", "gowork" })

-- Enable treesitter highlighting and indentation via native autocmd
vim.api.nvim_create_autocmd("FileType", {
    callback = function()
        pcall(vim.treesitter.start)
    end,
})
