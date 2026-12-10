vim.g.auto_format = true

--- Toggle auto format on save
local function toggle_format()
    vim.g.auto_format = not vim.g.auto_format
    vim.notify(
        string.format(
            "%s format on save...",
            vim.g.auto_format and "Enabling" or "Disabling"
        ),
        vim.log.levels.INFO
    )
end

vim.keymap.set(
    "n",
    "<leader>cF",
    toggle_format,
    { desc = "Toggle conform.nvim auto formatting" }
)

--- Determine whether to auto format on save
local function format_on_save()
    if not vim.g.auto_format then
        return nil
    end

    return { timeout_ms = 1000, lsp_format = "fallback" }
end

return {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
        {
            "<leader>cf",
            function()
                require("conform").format({ async = true })
            end,
            mode = "",
            desc = "Format buffer",
        },
    },
    opts = {
        formatters_by_ft = {
            lua = { "stylua" },
            python = { "ruff_format" },
            ["_"] = { "trim_whitespace", "trim_newlines" },
        },
        format_on_save = format_on_save,
    },
    init = function()
        vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
    end,
}
