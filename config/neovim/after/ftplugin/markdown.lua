-- Spell check on
vim.wo.spell = true

-- Don't wrap lines but break at work boundaries if turned on
vim.wo.wrap = false
vim.wo.linebreak = true

-- Toggle line wrap
vim.keymap.set("n", "<localleader>tw", function()
    vim.wo.wrap = not vim.wo.wrap
    vim.notify(
        string.format("%s text wrapping", vim.wo.wrap and "Enabling" or "Disabling"),
        vim.log.levels.INFO
    )
end, {
    buffer = true,
    desc = "Toggle line wrapping",
})

-- Insert new line when exceeding 80 characters
vim.opt_local.textwidth = 80

-- Toggle textwidth
vim.keymap.set("n", "<localleader>tt", function()
    vim.opt_local.textwidth = vim.opt_local.textwidth:get() == 0 and 80 or 0
    vim.notify(
        string.format("Textwidth set to %d", vim.opt_local.textwidth:get()),
        vim.log.levels.INFO
    )
end, {
    buffer = true,
    desc = "Toggle text width",
})
