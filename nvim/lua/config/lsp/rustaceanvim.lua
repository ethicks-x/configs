-- rustaceanvim is configured via vim.g.rustaceanvim (it manages rust-analyzer itself)
-- Keymaps and omnifunc are handled globally by the LspAttach autocmd in lua/lsp.lua
vim.g.rustaceanvim = {
    server = {
        on_attach = function(_, bufnr)
            vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
        end,
        default_settings = {
            ['rust-analyzer'] = {
                check = { command = 'clippy' },
            },
        },
    },
}

-- Format on save through rust-analyzer, which uses the edition from Cargo.toml
vim.api.nvim_create_autocmd('BufWritePre', {
    group = vim.api.nvim_create_augroup('RustFormatOnSave', { clear = true }),
    pattern = '*.rs',
    callback = function(args)
        vim.lsp.buf.format({ bufnr = args.buf })
    end,
})
