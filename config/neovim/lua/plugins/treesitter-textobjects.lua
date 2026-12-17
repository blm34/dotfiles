local function jump_to(method, capture)
    return function()
        require("nvim-treesitter-textobjects.move")[method](capture, "textobjects")
    end
end

return {
    "nvim-treesitter/nvim-treesitter-textobjects",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {
        move = {
            set_jumps = true,
        },
    },
    keys = {
        -- Functions
        {
            "]m",
            jump_to("goto_next_start", "@function.outer"),
            mode = { "n", "x", "o" },
            desc = "Next function",
        },
        {
            "[m",
            jump_to("goto_previous_start", "@function.outer"),
            mode = { "n", "x", "o" },
            desc = "Previous function",
        },

        {
            "]M",
            jump_to("goto_next_end", "@function.outer"),
            mode = { "n", "x", "o" },
            desc = "End of next function",
        },

        {
            "[M",
            jump_to("goto_previous_end", "@function.outer"),
            mode = { "n", "x", "o" },
            desc = "End of previous function",
        },

        -- Classes
        {
            "]c",
            jump_to("goto_next_start", "@class.outer"),
            mode = { "n", "x", "o" },
            desc = "Next class",
        },

        {
            "[c",
            jump_to("goto_previous_start", "@class.outer"),
            mode = { "n", "x", "o" },
            desc = "Previous class",
        },

        -- Conditionals
        {
            "]C",
            jump_to("goto_next", "@conditional.outer"),
            mode = { "n", "x", "o" },
            desc = "Next conditional",
        },

        {
            "[C",
            jump_to("goto_previous", "@conditional.outer"),
            mode = { "n", "x", "o" },
            desc = "Previous conditional",
        },

        -- Loops
        {
            "]o",
            jump_to("goto_next_start", "@loop.outer"),
            mode = { "n", "x", "o" },
            desc = "Next loop",
        },

        {
            "[o",
            jump_to("goto_previous_start", "@loop.outer"),
            mode = { "n", "x", "o" },
            desc = "Previous loop",
        },
    },
}
