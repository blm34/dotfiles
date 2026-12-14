return {
    "saghen/blink.cmp",
    event = "InsertEnter",
    dependencies = {
        "L3MON4D3/LuaSnip",
        "mikavilpas/blink-ripgrep.nvim",
    },
    version = "1.*",
    opts = {
        keymap = {
            preset = "none",
            ["<Tab>"] = { "select_next", "fallback" },
            ["<S-Tab>"] = { "select_prev", "fallback" },
            ["<CR>"] = { "accept", "fallback" },
            ["<C-e>"] = { "cancel", "fallback" },
            ["<C-u>"] = { "scroll_documentation_up", "fallback" },
            ["<C-d>"] = { "scroll_documentation_down", "fallback" },
            ["<C-k>"] = { "show_signature", "hide_signature", "fallback" },

            ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },

            ["<C-l>"] = { "snippet_forward", "fallback" },
            ["<C-h>"] = { "snippet_backward", "fallback" },
        },

        snippets = { preset = "luasnip" },

        completion = {
            list = {
                selection = { preselect = false, auto_insert = true },
            },
            menu = {
                draw = {
                    gap = 2,
                    columns = {
                        { "kind_icon", "label", "label_description", gap = 1 },
                        { "kind", "source_name", gap = 1 },
                    },
                },
            },
            documentation = { auto_show = true, auto_show_delay_ms = 500 },
        },

        fuzzy = {
            sorts = { "exact", "score", "sort_text" },
        },

        sources = {
            default = { "lsp", "path", "snippets", "buffer", "ripgrep" },
            per_filetype = {
                lua = { inherit_defaults = true, "lazydev" },
            },
            providers = {
                lazydev = {
                    name = "LazyDev",
                    module = "lazydev.integrations.blink",
                    score_offset = 100,
                },
                ripgrep = {
                    module = "blink-ripgrep",
                    name = "Ripgrep",
                    opts = {
                        prefix_min_len = 3,
                        project_root_marker = {
                            ".git",
                            "pyproject.toml",
                        },
                        backend = {
                            use = "gitgrep-or-ripgrep",
                        },
                    },
                },
            },
        },

        signature = {
            enabled = true,
            window = {
                min_width = 1,
                max_width = 120,
                max_height = 20,
                show_documentation = true,
            },
        },
    },
    opts_extend = { "sources.default" },
}
