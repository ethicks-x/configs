-- Linting, formatting and import sorting.
return {
    init_options = {
        settings = {
            -- a project's pyproject.toml / ruff.toml wins over the settings below
            configurationPreference = "filesystemFirst",
            lineLength = 100,
            exclude = { "__about__.py" },
            lint = { select = { "F", "I" } },
            configuration = { ["target-version"] = "py310" },
        },
    },
}
