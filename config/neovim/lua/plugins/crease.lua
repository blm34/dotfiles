return {
    "MarcusSanchez/crease.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
        sources = {
            lsp = true,
            treesitter = true,
            indent = true,
        },
        close_imports = false,
    },
}
