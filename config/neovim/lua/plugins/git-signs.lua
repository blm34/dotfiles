local function toggle_file_blame()
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        local buf = vim.api.nvim_win_get_buf(win)
        if vim.bo[buf].filetype == "gitsigns-blame" then
            vim.api.nvim_win_close(win, true)
            return
        end
    end

    -- return focus to original window once the blame window opens
    local origin = vim.api.nvim_get_current_win()
    vim.api.nvim_create_autocmd("FileType", {
        pattern = "gitsigns-blame",
        once = true,
        callback = function()
            vim.schedule(function()
                if vim.api.nvim_win_is_valid(origin) then
                    vim.api.nvim_set_current_win(origin)
                end
            end)
        end,
    })

    require("gitsigns").blame()
end

local function on_attach(bufnr)
    local gitsigns = require("gitsigns")

    -- Set buffer local keymaps
    local function map(lhs, rhs, opts, mode)
        mode = mode or "n"
        opts = type(opts) == "string" and { desc = opts } or opts
        opts.buffer = bufnr
        vim.keymap.set(mode, lhs, rhs, opts)
    end

    -- Navigation
    map("]h", function() gitsigns.nav_hunk("next") end, "Next git hunk")
    map("[h", function() gitsigns.nav_hunk("prev") end, "Previous git hunk")

    -- Actions
    map("<leader>gs", gitsigns.stage_hunk, "Stage hunk")
    map("<leader>gr", gitsigns.reset_hunk, "Reset hunk")
    map(
        "<leader>gs",
        function() gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end,
        "Stage selection",
        "v"
    )
    map(
        "<leader>gr",
        function() gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end,
        "Reset selection",
        "v"
    )

    map("<leader>gS", gitsigns.stage_buffer, "Stage buffer")
    map("<leader>gR", gitsigns.reset_buffer, "Reset buffer")
    map("<leader>gp", gitsigns.preview_hunk, "Preview hunk")

    map("<leader>gb", function() gitsigns.blame_line({ full = true }) end, "Git blame")

    map("<leader>qg", gitsigns.setqflist, "Git hunks to loc list")
    map("<leader>qG", function() gitsigns.setqflist("all") end, "Git hunks to qfl")

    -- Toggles
    map("<leader>gB", toggle_file_blame, "Git blame toggle")

    -- Text objects
    map("ih", gitsigns.select_hunk, "Git hunk", { "o", "x" })
end

return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
        on_attach = on_attach,
        sign_priority = 6,
        signs = {
            delete = { show_count = true },
            topdelete = { show_count = true },
            changeddelete = { show_count = true },
        },
        signs_staged = {
            delete = { show_count = true },
            topdelete = { show_count = true },
            changeddelete = { show_count = true },
        },
        count_chars = {
            [1] = "₁",
            [2] = "₂",
            [3] = "₃",
            [4] = "₄",
            [5] = "₅",
            [6] = "₆",
            [8] = "₈",
            [9] = "₉",
            ["+"] = "₊",
        },
    },
}
