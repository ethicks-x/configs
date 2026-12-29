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

-- Ruff: sort imports, then format. Synchronous so it finishes before a save.
local function ruff_format(bufnr)
    local client = vim.lsp.get_clients({ bufnr = bufnr, name = 'ruff' })[1]
    if not client then return false end

    local last = vim.api.nvim_buf_line_count(bufnr)
    local response = client:request_sync('textDocument/codeAction', {
        textDocument = vim.lsp.util.make_text_document_params(bufnr),
        range = { start = { line = 0, character = 0 }, ['end'] = { line = last, character = 0 } },
        context = { only = { 'source.organizeImports.ruff' }, diagnostics = {} },
    }, 1000, bufnr)

    for _, action in ipairs(response and response.result or {}) do
        if not action.edit then
            local resolved = client:request_sync('codeAction/resolve', action, 1000, bufnr)
            action = resolved and resolved.result or action
        end
        if action.edit then
            vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
        end
    end

    vim.lsp.buf.format({ bufnr = bufnr, id = client.id, timeout_ms = 1000 })
    return true
end

-- Format on save (Python)
vim.api.nvim_create_autocmd('BufWritePre', {
    group = vim.api.nvim_create_augroup('RuffFormatOnSave', { clear = true }),
    pattern = { '*.py', '*.pyi' },
    callback = function(args)
        ruff_format(args.buf)
    end,
})

-- 3. LspAttach Autocmd (replaces passing on_attach to every server)
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspConfig', { clear = true }),
    callback = function(args)
        local bufnr = args.buf
        vim.bo[bufnr].omnifunc = 'v:lua.vim.lsp.omnifunc'

        -- leave hover (K) to ty
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and client.name == 'ruff' then
            client.server_capabilities.hoverProvider = false
        end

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
            if not ruff_format(bufnr) then
                vim.lsp.buf.format({ async = true })
            end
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
    ty       = require('config.lsp.ty'),
    ruff     = require('config.lsp.ruff'),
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
