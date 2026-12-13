return {
    "chentoast/marks.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
        builtin_marks = { "'", "." },
        default_mappings = true,
        signs = true,
        refresh_interval = 250,
        sign_priority = { lower = 10, upper = 15, builtin = 5, bookmark = 20 },
    },
}
