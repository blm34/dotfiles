local detail = false

local function toggle_file_details()
    detail = not detail
    if detail then
        require("oil").set_columns({ "icon", "permissions", "size", "mtime" })
    else
        require("oil").set_columns({ "icon" })
    end
end

return {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
    keys = {
        {
            "<leader>o",
            "<cmd>Oil --float<cr>",
            desc = "Open oil in floating window",
        },
        {
            "<leader>O",
            "<cmd>topleft 40vsplit | Oil<cr>",
            desc = "Open oil in vertical split",
        },
    },
    opts = {
        default_file_explorer = true,
        win_options = {
            signcolumn = "yes:2",
        },
        lsp_file_methods = {
            timeout_ms = 5000,
            autosave_changes = "unmodified",
        },
        watch_for_changes = true,
        keymaps = {
            ["g?"] = false,
            ["<C-h>"] = false,
            ["?"] = {
                "actions.show_help",
                desc = "Show help",
                mode = "n",
            },
            ["<C-s>"] = {
                "actions.select",
                desc = "Horizontal split",
                opts = { horizontal = true },
            },
            ["<C-v>"] = {
                "actions.select",
                desc = "Vertical split",
                opts = { vertical = true },
            },
            ["gd"] = {
                desc = "Toggle file detail view",
                callback = toggle_file_details,
            },
        },
    },
}
