return {
    "amansingh-afk/milli.nvim",
    event = "VeryLazy",
    config = function()
        require("milli").screensaver({ splash = "neovim", after = 180 })
    end,
}
