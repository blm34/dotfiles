return {
    "abecodes/tabout.nvim",
    event = { "InsertEnter" },
    dependencies = { "saghen/blink.cmp" },
    opts = {
        tabouts = {
            { open = "'", close = "'" },
            { open = '"', close = '"' },
            { open = "`", close = "`" },
            { open = "(", close = ")" },
            { open = "[", close = "]" },
            { open = "{", close = "}" },
            { open = "<", close = ">" },
        },
    },
}
