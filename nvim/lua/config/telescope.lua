local telescope = require('telescope')
telescope.setup({
    extensions = {
        media_files = {
            -- filetypes whitelist
            -- defaults to {"png", "jpg", "mp4", "webm", "pdf"}
            filetypes = {"png", "jpg", "jpeg", "webp", "svg", "pdf", "mkv", "mp4", "webm"}
            -- find commands (default: fd)
            -- find_cmd = "rg"
        },
    },
})
telescope.load_extension("media_files")
