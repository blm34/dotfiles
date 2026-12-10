return {
    "williamboman/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        "mason-org/mason.nvim",
        "neovim/nvim-lspconfig",
    },
    opts = {
        ensure_installed = {
            "basedpyright",  -- Python
            "ruff",          -- Python linting
            "lua_ls",        -- Lua
            "stylua",        -- Lua linting
            "bashls",        -- Bash
            "marksman",      -- Markdown
            "texlab",        -- Latex
            "rust_analyzer", -- Rust
        },
    }
}
