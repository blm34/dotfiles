return {
    "kylechui/nvim-surround",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
        require("nvim-surround").setup({
            highlight = { duration = 0 },
            move_cursor = "sticky",
        })
    end,
}
