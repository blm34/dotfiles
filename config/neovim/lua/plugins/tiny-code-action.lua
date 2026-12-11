local function format_title(action, client)
    local title = client.name and string.format("%s: ", client.name) or ""
    return title .. action.title
end

return {
    "rachartier/tiny-code-action.nvim",
    event = "LspAttach",
    keys = {
        {
            "<leader>ca",
            function() require("tiny-code-action").code_action() end,
            desc = "See available code actions",
        },
    },
    opts = {
        backend = "vim",
        format_title = format_title,
        picker = {
            "buffer",
            opts = {
                hotkeys = true,
                hotkeys_mode = "sequential",
                auto_preview = true,
                auto_accept = false,
            },
        },
    },
}
