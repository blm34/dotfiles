vim.api.nvim_create_autocmd("FileType", {
    pattern = "lazygit",
    callback = function(args)
        vim.keymap.set("t", "j", "j", { buffer = args.buf, nowait = true })
    end,
})

vim.g.lazygit_floating_window_scaling_factor = 0.97
vim.g.lazygit_floating_window_winblend = 10

return {
    "kdheepak/lazygit.nvim",
    lazy = true,
    cmd = {
        "LazyGit",
        "LazyGitConfig",
        "LazyGitCurrentFile",
        "LazyGitFilter",
        "LazyGitFilterCurrentFile",
    },

    dependencies = {
        "nvim-lua/plenary.nvim",
    },

    keys = {
        { "<leader>gg", "<CMD>LazyGit<CR>", desc = "Open LazyGit" },
        {
            "<leader>gh",
            "<CMD>LazyGitFilterCurrentFile<CR>",
            desc = "Current file's commits",
        },
    },
}
