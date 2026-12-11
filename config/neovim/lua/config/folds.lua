local icons = require("icons").folding

--  Text to show on closed folds
_G.CustomFoldText = function()
    local start_line = vim.v.foldstart
    local end_line = vim.v.foldend

    local first_line = vim.fn.getline(start_line)
    local line_count = end_line - start_line + 1

    return {
        { first_line, "Folded" },
        { "  " .. icons.contains .. " " .. line_count, "Comment" },
    }
end

-- Start with all folds open
vim.opt.foldenable = true
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99

-- Only show the fold column when there are folds
vim.opt.foldcolumn = "auto"

-- Custom fold text
vim.opt.foldtext = "v:lua.CustomFoldText()"

-- Characters to use to show folds in fold column
vim.opt.fillchars = {
    fold = " ",
    foldclose = icons.closed,
    foldopen = icons.open,
    foldsep = " ",
    foldinner = " ",
}

--- Check if an LSP is attached that supports folding
local function has_lsp_folding(buf)
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf })) do
        if client:supports_method("textDocument/foldingRange") then
            return true
        end
    end

    return false
end

--- Check if a buffer has a treesitter parser available
local function has_treesitter(buf)
    if not vim.treesitter or not vim.treesitter.get_parser then
        return false
    end

    local ok, parser = pcall(vim.treesitter.get_parser, buf)
    return ok and parser ~= nil
end

--- Update the folding method in for given buffer
local function update_folding(buf)
    local method
    local expr

    if has_lsp_folding(buf) then
        method = "expr"
        expr = "v:lua.vim.lsp.foldexpr()"
    elseif has_treesitter(buf) then
        method = "expr"
        expr = "v:lua.vim.treesitter.foldexpr()"
    else
        method = "indent"
    end

    -- Update all windows with this buffer
    for _, win in ipairs(vim.fn.win_findbuf(buf)) do
        vim.wo[win].foldmethod = method
        vim.wo[win].foldexpr = expr or ""
    end
end

local fold_source_group =
    vim.api.nvim_create_augroup("blm34/DynamicFolding", { clear = true })

-- Update fold method when entering a buffer or changing filetype
vim.api.nvim_create_autocmd({ "BufWinEnter", "FileType" }, {
    group = fold_source_group,
    desc = "Update fold method when entering a buffer",
    callback = function(ev) update_folding(ev.buf) end,
})

-- Prefer LSP folding when possible
vim.api.nvim_create_autocmd("LspAttach", {
    group = fold_source_group,
    desc = "Check LSP for folding method on attach",
    callback = function(ev) update_folding(ev.buf) end,
})

-- Re-evaluate when an LSP detaches
vim.api.nvim_create_autocmd("LspDetach", {
    group = fold_source_group,
    desc = "Re-evaluate folding method when lsp detaches",
    callback = function(ev)
        vim.schedule(function() update_folding(ev.buf) end)
    end,
})
