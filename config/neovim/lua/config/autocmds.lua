-- Toggle line numbers on/off depending on current mode/active window
local line_numbers_group =
    vim.api.nvim_create_augroup("blm34/toggle_line_numbers", { clear = true })

vim.api.nvim_create_autocmd(
    { "BufEnter", "FocusGained", "InsertLeave", "CmdlineLeave", "WinEnter" },
    {
        group = line_numbers_group,
        desc = "Toggle relative line numbers on",
        callback = function()
            if vim.wo.nu and not vim.startswith(vim.api.nvim_get_mode().mode, "i") then
                vim.wo.relativenumber = true
            end
        end,
    }
)

vim.api.nvim_create_autocmd(
    { "BufLeave", "FocusLost", "InsertEnter", "CmdlineEnter", "WinLeave" },
    {
        group = line_numbers_group,
        desc = "Toggle relative line numbers off",
        callback = function(args)
            if vim.wo.nu then
                vim.wo.relativenumber = false
            end

            -- Redraw here to avoid having to type something for the numbers to update
            if args.event == "CmdlineEnter" then
                if not vim.tbl_contains({ "@", "-" }, vim.v.event.cmdtype) then
                    vim.cmd.redraw()
                end
            end
        end,
    }
)

-- Turn off cursor line in inactive windows
local cursor_line_group =
    vim.api.nvim_create_augroup("blm34/toggle_cursor_line", { clear = true })

local excluded_files = {
    dashboard = true,
    TelescopePrompt = true,
    mason = true,
    lazy = true,
    oil_preview = true,
}

vim.api.nvim_create_autocmd({ "WinLeave" }, {
    group = cursor_line_group,
    desc = "Turn off cursor line in inactive window",
    callback = function() vim.opt_local.cursorline = false end,
})

vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter", "FileType" }, {
    group = cursor_line_group,
    desc = "Turn on cursor line in active window",
    callback = function()
        vim.opt_local.cursorline = not excluded_files[vim.bo.filetype]
    end,
})

-- Update buffers if changed and not modified
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
    group = vim.api.nvim_create_augroup("blm34/update_buffer", { clear = true }),
    desc = "Update buffer if changed externally",
    command = "checktime",
})

-- Restore cursor position when reopening files
vim.api.nvim_create_autocmd("BufReadPost", {
    group = vim.api.nvim_create_augroup("blm34/restore_cursor", { clear = true }),
    desc = "Restore cursor position when reopening a file",
    callback = function()
        local mark = vim.api.nvim_buf_get_mark(0, '"')
        local line_count = vim.api.nvim_buf_line_count(0)

        if mark[1] > 0 and mark[1] <= line_count then
            vim.api.nvim_win_set_cursor(0, mark)
        end
    end,
})

-- Highlight text after yanking
vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("blm34/highlight_yanked", { clear = true }),
    desc = "Highlight yanked text",
    callback = function()
        vim.hl.on_yank({ timeout = 250 })
    end,
})

-- Auto resize splits
vim.api.nvim_create_autocmd("VimResized", {
    group = vim.api.nvim_create_augroup("blm34/resize_splits", { clear = true }),
    desc = "Automatically resize splits",
    command = "wincmd =",
})

-- Close specific buffers with `q`
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("blm34/close_with_q", { clear = true }),
    desc = "Make temporary buffers easier to close",
    pattern = {
        "help",
        "qf",
        "checkhealth",
        "man",
        "lspinfo",
    },
    callback = function(event)
        vim.bo[event.buf].buflisted = false

        vim.keymap.set("n", "q", "<cmd>close<cr>", {
            buffer = event.buf,
            silent = true,
            desc = "Close temporary window",
        })
    end,
})

-- Open help windows in a vertical split
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("blm34/vertical_split_help", { clear = true }),
    desc = "Open help windows in a vertical split",
    pattern = "help",
    command = "wincmd L",
})

-- Don't continue comments in a new line
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup(
        "blm34/auto_continue_comment",
        { clear = true }
    ),
    desc = "Don't autocontinue comments in certain filetypes",
    pattern = {
        "lua",
        "python",
    },
    callback = function() vim.opt_local.formatoptions:remove({ "c", "r", "o" }) end,
})

-- Add syntax highlighting to dotenv files
vim.api.nvim_create_autocmd("BufRead", {
    group = vim.api.nvim_create_augroup(
        "blm34/dotenv_syntax_highlights",
        { clear = true }
    ),
    desc = "Add syntax highlighting to dotenv files",
    pattern = { ".env", ".env.*" },
    callback = function() vim.bo.filetype = "dosini" end,
})
