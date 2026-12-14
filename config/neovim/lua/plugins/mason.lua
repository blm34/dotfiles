return {
    "mason-org/mason.nvim",
    cmd = { "Mason" },
    keys = {
        { "<leader>M", "<cmd>Mason<cr>", desc = "Open Mason" },
    },
    opts = {
        ui = {
            icons = {
                package_installed = "✓",
                package_pending = "➜",
                package_uninstalled = "✗",
            },
        },
    },
}
