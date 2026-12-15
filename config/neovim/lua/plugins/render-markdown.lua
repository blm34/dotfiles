return {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    keys = {
        {
            "<localleader>tr",
            "<cmd>RenderMarkdown buf_toggle<cr>",
            desc = "Toggle markdown rendering",
        },
        {
            "<localleader>p",
            "<cmd>RenderMarkdown preview<cr>",
            desc = "Markdown preview (split)",
        },
    },
    opts = {
        completions = {
            blink = { enabled = true },
            lsp = { enabled = true },
        },
    },
}
