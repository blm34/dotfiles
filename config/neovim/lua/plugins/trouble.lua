return {
    "folke/trouble.nvim",
    cmd = "Trouble",
    keys = {
        {
            "<leader>ld",
            "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
            desc = "Trouble buffer local diagnostics",
        },
        {
            "<leader>lD",
            "<cmd>Trouble diagnostics toggle<cr>",
            desc = "Trouble diagnostics",
        },
        {
            "<leader>le",
            "<cmd>Trouble diagnostic_errors toggle<cr>",
            desc = "Trouble diagnostic errors",
        },
        {
            "<leader>ls",
            "<cmd>Trouble symbols toggle focus=false pinned=true win.position=right<cr>",
            desc = "Trouble symbols",
        },
        {
            "<leader>ll",
            "<cmd>Trouble loclist toggle<cr>",
            desc = "Trouble location list",
        },
        {
            "<leader>lq",
            "<cmd>Trouble qflist toggle<cr>",
            desc = "Trouble quickfix list",
        },
    },
    opts = {
        auto_close = true,
        modes = {
            diagnostics = {
                preview = {
                    type = "split",
                    relative = "win",
                    position = "right",
                    size = 0.4,
                },
            },
            diagnostic_errors = {
                mode = "diagnostics",
                filter = {
                    severity = vim.diagnostic.severity.ERROR,
                },
                preview = {
                    type = "split",
                    relative = "win",
                    position = "right",
                    size = 0.4,
                },
            },
            symbols = {
                auto_preview = false,
            },
            qflist = {
                preview = {
                    type = "split",
                    relative = "win",
                    position = "right",
                    size = 0.4,
                },
            },
            loclist = {
                preview = {
                    type = "split",
                    relative = "win",
                    position = "right",
                    size = 0.4,
                },
            },
        },
    },
}
