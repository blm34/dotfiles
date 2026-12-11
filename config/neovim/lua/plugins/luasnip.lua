return {
    "L3MON4D3/LuaSnip",
    version = "v2.*",
    dependencies = { "rafamadriz/friendly-snippets" },
    config = function()
        local ls = require("luasnip")
        local types = require("luasnip.util.types")

        ls.setup({
            history = true,
            region_check_events = "CursorMoved",
            delete_check_events = "TextChanged",
            update_events = "TextChanged,TextChangedI",
            ext_opts = {
                [types.insertNode] = {
                    active = { hl_group = "SnippetTabstopActive" },
                    unvisited = {
                        virt_text = { { "␣", "DiagnosticHint" } },
                        virt_text_pos = "inline",
                    },
                },
                [types.exitNode] = {
                    unvisited = {
                        virt_text = { { "␣", "DiagnosticHint" } },
                        virt_text_pos = "inline",
                    },
                },
                [types.choiceNode] = {
                    active = {
                        virt_text = {
                            { "(choice) <C-j> next, <C-c> pick", "LspInlayHint" },
                        },
                    },
                },
            },
        })

        local loader = require("luasnip.loaders.from_vscode")
        loader.lazy_load()
        -- TODO: Define my own custom snippets
        -- loader.lazy_load({ paths = { vim.fs.joinpath(vim.fn.stdpath("config"), "snippets") } })

        vim.keymap.set({ "i", "s" }, "<C-j>", function()
            if ls.choice_active() then ls.change_choice(1) end
        end, { desc = "Next snippet choice" })

        vim.keymap.set({ "i", "s" }, "<C-c>", function()
            if ls.choice_active() then
                require("luasnip.extras.select_choice")()
            else
                vim.api.nvim_feedkeys(vim.keycode("<C-c>"), "n", false)
            end
        end, { desc = "Pick snippet choice" })
    end,
}
