local opts = {
    close_if_last_window = false,
        filesystem = {
            follow_current_file = {
                enabled = true,
            },
            use_libuv_file_watcher = true, -- Auto-updates tree when files change on disk
            filtered_items = {
                visible = false, -- Hide dotfiles by default
                hide_dotfiles = false,
                hide_gitignored = false,
            },
        },
        window = {
            width = 22,
            mappings = {
                -- ["<space>"] = "none", -- Avoid conflicts with leader key
            },
        },
}

return opts
