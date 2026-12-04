local column = 80

local timer = vim.uv.new_timer()
assert(timer, "Colour column timer was not initialised")

local ignored_filetypes = {
    dashboard = true,
}

local function update_colour_column()
    local buf = vim.api.nvim_get_current_buf()
    local win = vim.api.nvim_get_current_win()

        -- Ignore special buffers
        if vim.bo[buf].buftype ~= "" then return end

        -- Ignore specific filetypes
        if ignored_filetypes[vim.bo[buf].filetype] then
            vim.wo[win].colorcolumn = ""
            return
        end

        local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
        local show = false

        for _, line in ipairs(lines) do
            if vim.fn.strdisplaywidth(line) > column then
                show = true
                break
            end
        end

        vim.wo[win].colorcolumn = show and tostring(column) or ""
    end

local function debounced_update_colour_column()
    timer:stop()
    timer:start(500, 0, function()
        timer:stop()
        vim.schedule(function()
            update_colour_column()
        end)
    end)
end

local augroup = vim.api.nvim_create_augroup( "blm34/DynamicColourColumn", { clear = true })

vim.api.nvim_create_autocmd({ "BufEnter", "TextChanged", "TextChangedI" }, {
    group = augroup,
    desc = "Set colour column if there is a line that extends beyond it",
    callback = debounced_update_colour_column,
})
