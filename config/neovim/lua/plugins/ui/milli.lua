return {
    "amansingh-afk/milli.nvim",
    config = function()
        require("milli").screensaver({ splash = "neovim", after = 180 })
    end
}
