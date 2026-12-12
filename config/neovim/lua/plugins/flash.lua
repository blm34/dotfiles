return {
    "folke/flash.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
        labels = "asdfghjklqwertyuiopzxcvbnm",
        search = {
            exclude = { "NvimTree" },
        },
        modes = {
            char = {
                jump_labels = true,
                label = { exclude = "hjkliardcqpx" },

                char_actions = function()
                    return {
                        [";"] = "next",
                        [","] = "prev",
                    }
                end,

                config = function(opts)
                    opts.autohide = opts.autohide
                        or (vim.fn.mode(true):find("no") and vim.v.operator == "y")

                    opts.jump_labels = opts.jump_labels
                        and vim.fn.mode(true):find("no") == nil
                        and vim.v.count == 0
                        and vim.fn.reg_executing() == ""
                        and vim.fn.reg_recording() == ""
                end,
            },
        },
        label = {
            before = true,
            after = false,
        },
    },
    keys = {
        {
            "gs",
            function() require("flash").jump() end,
            mode = { "n", "x", "o" },
            desc = "Search with flash",
        },
        {
            "gS",
            function() require("flash").treesitter() end,
            mode = { "n", "x", "o" },
            desc = "Flash Treesitter",
        },
        {
            "r",
            function() require("flash").remote() end,
            mode = "o",
            desc = "Remote Flash",
        },
    },
}
