return {
    settings = {
        pylsp = {
            plugins = {
                ruff = {
                    enabled = true,
                    formatEnabled = true,
                    extendSelect = { "I" },
                    extendIgnore = { "C90", "W291", "W293", "W391" },
                    format = { "I" },
                    severities = { ["D212"] = "I" },
                    unsafeFixes = false,

                    -- Rules ignored when a pyproject.toml or ruff.toml is present:
                    lineLength = 100,
                    exclude = { "__about__.py" },
                    select = { "F" },
                    ignore = { "D210" },
                    perFileIgnores = { ["__init__.py"] = "CPY001" },
                    preview = false,
                    targetVersion = "py310",
                },
            },
        },
    },
}
