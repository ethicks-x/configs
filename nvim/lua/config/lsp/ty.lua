-- Type checking, completion, hover, go-to-definition and rename.
-- ty picks up the project's .venv (created by uv) on its own.
return {
    -- Without a root, ty refuses to rename in files outside Neovim's cwd,
    -- so loose scripts fall back to their own folder.
    root_dir = function(bufnr, on_dir)
        local markers = { 'ty.toml', 'pyproject.toml', 'setup.py', 'setup.cfg', 'requirements.txt', '.git' }
        on_dir(vim.fs.root(bufnr, markers) or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
    end,
    settings = {
        ty = {
            showSyntaxErrors = false, -- ruff already reports these
        },
    },
}
