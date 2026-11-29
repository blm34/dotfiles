vim.cmd("packadd nvim.undotree")

--- Auto resize the undotree window
local function resize_undotree(buf)
    if vim.bo[buf].filetype ~= "nvim-undotree" then
        return
    end

    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
    local max_width = 20

    for _, line in ipairs(lines) do
        local width = vim.fn.strdisplaywidth(line)
        max_width = math.max(max_width, width + 1)
    end

    local win = vim.b[buf].nvim_is_undotree

    if win and vim.api.nvim_win_is_valid(win) then
        vim.api.nvim_win_set_width(win, max_width)
    end
end

-- Autocommand group for auto resizing
local augroup = vim.api.nvim_create_augroup("blm34/resize_undotree", { clear = true })

-- When the undotree is opened, resize it and close left cols
vim.api.nvim_create_autocmd("FileType", {
    group = augroup,
    desc = "Autofit undotree width and turn off status columns",
    pattern = "nvim-undotree",
    callback = function(ev)
        -- turn off numbers, sign col, fold col
        local win = vim.fn.bufwinid(ev.buf)

        if win ~= -1 then
            vim.wo[win].number = false
            vim.wo[win].relativenumber = false
            vim.wo[win].statuscolumn = ""
            vim.wo[win].signcolumn = "no"
            vim.wo[win].foldcolumn = "0"
        end

        resize_undotree(ev.buf)
    end,
})

-- Resize when the source buffer changes
vim.api.nvim_create_autocmd({ "TextChanged", "InsertLeave" }, {
    group = augroup,
    desc = "Autosize undotree width",
    callback = function(ev)
        local win = vim.b[ev.buf].nvim_undotree

        if win and vim.api.nvim_win_is_valid(win) then
            vim.schedule(function()
                if vim.api.nvim_win_is_valid(win) then
                    resize_undotree(vim.apI.nvim_win_get_buf(win))
                end
            end)
        end
    end,
})


--- Toggle the undotree
local function toggle()
    require("undotree").open({
        command = "topleft vnew",
    })
end

vim.keymap.set("n", "<leader>u", toggle, { desc = "Toggle undotree" })
