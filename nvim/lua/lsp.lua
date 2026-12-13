-- 1. Setup Mason
require('mason').setup({
    ui = {
        icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗",
        },
    },
})

-- Diagnostic symbols, used by both the sign column and the statusline (needs a Nerd Font)
vim.diagnostic.config({
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN]  = " ",
            [vim.diagnostic.severity.INFO]  = " ",
            [vim.diagnostic.severity.HINT]  = " ",
        },
    },
})

-- 2. Diagnostic Keymaps
local opts = { noremap = true, silent = true }
vim.keymap.set('n', '<space>e', vim.diagnostic.open_float, opts)
vim.keymap.set('n', '[d', function() vim.diagnostic.jump({ count = -1, float = true }) end, opts)
vim.keymap.set('n', ']d', function() vim.diagnostic.jump({ count = 1, float = true }) end, opts)
vim.keymap.set('n', '<space>q', vim.diagnostic.setloclist, opts)

-- 3. LspAttach Autocmd (replaces passing on_attach to every server)
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspConfig', { clear = true }),
    callback = function(args)
        local bufnr = args.buf
        vim.bo[bufnr].omnifunc = 'v:lua.vim.lsp.omnifunc'

        local bufopts = { noremap = true, silent = true, buffer = bufnr }
        vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, bufopts)
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, bufopts)
        vim.keymap.set('n', 'K', vim.lsp.buf.hover, bufopts)
        vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, bufopts)
        vim.keymap.set('i', '<C-k>', vim.lsp.buf.signature_help, bufopts)
        vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, bufopts)
        vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, bufopts)
        vim.keymap.set('n', '<space>wl', function()
            print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
        end, bufopts)
        vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, bufopts)
        vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, bufopts)
        vim.keymap.set('n', '<space>ca', vim.lsp.buf.code_action, bufopts)
        vim.keymap.set('n', 'gr', vim.lsp.buf.references, bufopts)
        vim.keymap.set('n', '<space>f', function()
            vim.lsp.buf.format({ async = true })
        end, bufopts)
    end,
})

-- 4. Global Capabilities (applied to all LSPs via wildcard '*')
local capabilities = require('cmp_nvim_lsp').default_capabilities()
vim.lsp.config('*', {
    capabilities = capabilities,
})

-- 5. Register Servers from lua/config/lsp/
-- To add a new LSP: create lua/config/lsp/<server>.lua and add it here.
local servers = {
    bashls   = require('config.lsp.bashls'),
    clangd   = require('config.lsp.clangd'),
    gopls    = require('config.lsp.gopls'),
    eslint   = require('config.lsp.eslint'),
    ast_grep = require('config.lsp.ast_grep'),
    pylsp    = require('config.lsp.pylsp'),
    lua_ls   = require('config.lsp.lua_ls'),
    ts_ls    = require('config.lsp.ts_ls'),
}

if require('mason-registry').is_installed('vue-language-server') then
    servers.vue_ls = require('config.lsp.vue_ls')
end

-- 6. Apply Server Configs & Enable
for server_name, server_config in pairs(servers) do
    vim.lsp.config(server_name, server_config)
    vim.lsp.enable(server_name)
end

-- 7. Ensure Servers are Installed via Mason
require('mason-lspconfig').setup({
    ensure_installed = vim.tbl_keys(servers),
})

-- 8. Standalone / Plugin-Managed LSPs
require('config.lsp.rustaceanvim')
