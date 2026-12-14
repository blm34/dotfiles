return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        local ensure_installed = {
            "lua",
            "python",
            "bash",
            "csv",
            "git_config",
            "git_rebase",
            "gitcommit",
            "gitignore",
            "html",
            "json",
            "markdown",
            "markdown_inline",
            "regex",
            "sql",
            "toml",
            "vimdoc",
            "yaml",
        }

        require("nvim-treesitter").install(ensure_installed)

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("blm34/treesitter", { clear = true }),
            desc = "Start treesitter highlighting",
            callback = function(ev)
                local lang = vim.treesitter.language.get_lang(ev.match)
                if not lang then return end

                local ok, parser = pcall(vim.treesitter.get_parser, ev.buf, lang)
                if not ok or not parser then return end

                vim.treesitter.start(ev.buf, lang)
            end,
        })
    end,
}
