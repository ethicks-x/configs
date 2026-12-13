local config = {
    filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact', 'vue' },
}

local ok, mason_registry = pcall(require, 'mason-registry')
local vue_pkg_name = 'vue-language-server'

if ok and mason_registry.is_installed(vue_pkg_name) then
    local mason_root = require('mason.settings').current.install_root_dir
    local vue_path = mason_root .. '/packages/' .. vue_pkg_name .. '/node_modules/@vue/language-server'

    config.init_options = {
        plugins = {
            {
                name = '@vue/typescript-plugin',
                location = vue_path,
                languages = { 'vue' },
            },
        },
    }
end

return config
