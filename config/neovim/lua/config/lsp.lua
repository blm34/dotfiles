local icons = require("icons").diagnostics

-- Inject blink completion capabilities into all servers
vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })

-- Sets up LSP keymaps and autocommands for the given buffer
local function on_attach(client, bufnr)
    -- Shorthand for defining a keymap. `mode` defaults to 'n', and opts is
    -- treated as a description if it is a string.
    local function keymap(lhs, rhs, opts, mode)
        mode = mode or "n"
        opts = type(opts) == "string" and { desc = opts } or opts
        opts.buffer = bufnr
        opts.silent = true
        vim.keymap.set(mode, lhs, rhs, opts)
    end

    -- Navigation / Search

    if client:supports_method("textDocument/references") then
        keymap(
            "<leader>flr",
            "<cmd>Telescope lsp_references<cr>",
            "Search LSP references"
        )
    end

    if client:supports_method("textDocument/typeDefinition") then
        keymap(
            "<leader>flt",
            "<cmd>Telescope lsp_type_definitions<cr>",
            "Search type definitions"
        )
    end

    if client:supports_method("textDocument/documentSymbol") then
        keymap(
            "<leader>fls",
            "<cmd>Telescope lsp_document_symbols<cr>",
            "Search LSP symbols"
        )
    end

    if client:supports_method("workspace/symbol") then
        keymap(
            "<leader>flS",
            "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>",
            "Search workspace symbols"
        )
    end

    if client:supports_method("textDocument/definition") then
        keymap("gd", "<cmd>Telescope lsp_definitions<cr>", "Go to definition")
    end

    if client:supports_method("textDocument/declaration") then
        keymap("gD", vim.lsp.buf.declaration, "Go to declaration")
    end

    if client:supports_method("textDocument/implementation") then
        keymap(
            "<leader>fli",
            "<cmd>Telescope lsp_implementations<cr>",
            "Search implementations"
        )
    end

    if client:supports_method("textDocument/prepareCallHierarchy") then
        keymap(
            "<leader>flc",
            "<cmd>Telescope lsp_incoming_calls<cr>",
            "Search incoming calls"
        )
        keymap(
            "<leader>flC",
            "<cmd>Telescope lsp_outgoing_calls<cr>",
            "Search outgoing calls"
        )
    end

    -- Editing

    if client:supports_method("textDocument/codeAction") then
        require("config.lightbulb").attach_lightbulb(bufnr, client)
        keymap(
            "<leader>ca",
            vim.lsp.buf.code_action,
            "See available code actions",
            { "n", "v" }
        )
    end

    if client:supports_method("textDocument/rename") then
        keymap("<leader>rn", vim.lsp.buf.rename, "Smart rename")
    end

    -- Visual aids

    if client:supports_method("textDocument/documentHighlight") then
        local augroup =
            vim.api.nvim_create_augroup("blm34/cursor_highlights", { clear = false })
        vim.api.nvim_clear_autocmds({ group = augroup, buffer = bufnr })

        vim.api.nvim_create_autocmd({ "CursorHold", "InsertLeave" }, {
            group = augroup,
            desc = "Highlight references under the cursor",
            buffer = bufnr,
            callback = vim.lsp.buf.document_highlight,
        })

        vim.api.nvim_create_autocmd({ "CursorMoved", "InsertEnter", "BufLeave" }, {
            group = augroup,
            desc = "Clear highlight references",
            buffer = bufnr,
            callback = vim.lsp.buf.clear_references,
        })
    end

    if client:supports_method("textDocument/inlayHint") then
        vim.b[bufnr].inlay_hints = false

        local function toggle_inlay_hints()
            vim.b[bufnr].inlay_hints = not vim.b[bufnr].inlay_hints
            vim.notify(
                string.format(
                    "%s inlay hints...",
                    vim.b[bufnr].inlay_hints and "Enabling" or "Disabling"
                ),
                vim.log.levels.INFO
            )
            vim.lsp.inlay_hint.enable(vim.b[bufnr].inlay_hints, { bufnr = bufnr })
        end

        keymap("<leader>h", toggle_inlay_hints, "Toggle inlay hints")

        local augroup =
            vim.api.nvim_create_augroup("blm34/toggle_inlay_hints", { clear = false })
        vim.api.nvim_clear_autocmds({ group = augroup, buffer = bufnr })

        vim.api.nvim_create_autocmd("InsertEnter", {
            group = augroup,
            desc = "Enable inlay hints",
            buffer = bufnr,
            callback = function()
                if vim.b[bufnr].inlay_hints then
                    vim.lsp.inlay_hint.enable(false, { bufnr = bufnr })
                end
            end,
        })

        vim.api.nvim_create_autocmd("InsertLeave", {
            group = augroup,
            desc = "Disable inlay hints",
            buffer = bufnr,
            callback = function()
                if vim.b[bufnr].inlay_hints then
                    vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
                end
            end,
        })
    end
end

-- Configure diagnostics

local function format_diagnostic_virtual_text(diagnostic)
    -- Nicer names for some sources
    local special_sources = {
        ["Lua Diagnostics."] = "lua",
        ["Lua Syntax Check."] = "lua",
    }

    local message = icons[vim.diagnostic.severity[diagnostic.severity]]
    if diagnostic.source then
        message = string.format(
            "%s %s",
            message,
            special_sources[diagnostic.source] or diagnostic.source
        )
    end
    if diagnostic.code then
        message = string.format("%s[%s]", message, diagnostic.code)
    end

    return message .. " "
end

vim.diagnostic.config({
    -- Define gutter signs
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = icons.ERROR .. " ",
            [vim.diagnostic.severity.WARN] = icons.WARN .. " ",
            [vim.diagnostic.severity.INFO] = icons.INFO .. " ",
            [vim.diagnostic.severity.HINT] = icons.HINT .. " ",
        },
    },
    -- Define virtual text
    virtual_text = {
        prefix = "",
        spacing = 2,
        format = format_diagnostic_virtual_text,
    },
    -- Define floating diagnostics
    float = {
        source = "if_many",
        prefix = function(diagnostic)
            local level = vim.diagnostic.severity[diagnostic.severity]
            local prefix = string.format(" %s ", icons[level])
            return prefix, "Diagnostic" .. level:sub(1, 1) .. level:sub(2):lower()
        end,
    },
    severity_sort = true,
    jump = { float = true },
})

-- Set up when LSP server attaches
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("blm34/set_up_lsp", { clear = true }),
    desc = "Configure LSP",
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client then on_attach(client, args.buf) end
    end,
})
