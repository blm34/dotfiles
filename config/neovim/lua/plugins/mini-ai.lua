return {
    "nvim-mini/mini.ai",
    version = "*",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-treesitter/nvim-treesitter-textobjects" },
    config = function()
        local ai = require("mini.ai")
        local ts = ai.gen_spec.treesitter

        ai.setup({
            mappings = {
                around_next = "aN",
                inside_next = "iN",
                around_last = "aL",
                inside_last = "iL",
            },

            custom_textobjects = {
                -- function definition
                F = ts({
                    a = "@function.outer",
                    i = "@function.inner",
                }),

                -- classes
                C = ts({
                    a = "@class.outer",
                    i = "@class.inner",
                }),

                -- conditionals
                d = ts({
                    a = { "@conditional.outer" },
                    i = { "@conditional.inner" },
                }),

                -- loops
                o = ts({
                    a = { "@loop.outer" },
                    i = { "@loop.inner" },
                }),
            },
        })
    end,
}
