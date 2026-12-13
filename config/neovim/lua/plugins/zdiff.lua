-- Generic telescope picker for zdiff
local function zdiff_picker(opts)
    opts.get_ref = opts.get_ref or function(value) return value end

    local pickers = require("telescope.pickers")
    local finders = require("telescope.finders")
    local conf = require("telescope.config").values
    local actions = require("telescope.actions")
    local action_state = require("telescope.actions.state")

    local cwd = vim.fn.systemlist("git rev-parse --show-toplevel")[1]

    if not cwd or cwd == "" then
        vim.notify("Not inside a Git repository", vim.log.levels.WARN)
        return
    end

    pickers
        .new({}, {
            prompt_title = opts.prompt_title,
            finder = finders.new_oneshot_job(opts.command, { cwd = cwd }),
            sorter = conf.generic_sorter({}),
            attach_mappings = function(prompt_bufnr)
                actions.select_default:replace(function()
                    local selection = action_state.get_selected_entry()
                    actions.close(prompt_bufnr)

                    if selection then
                        local ref = opts.get_ref(selection.value)
                        if ref then
                            vim.cmd.Zdiff({ args = { ref } })
                        end
                    end
                end)

                return true
            end,
        })
        :find()
end

-- Custom logic to select a branch to diff from with telescope
local function zdiff_branch()
    local command = {
        "git",
        "for-each-ref",
        "--format=%(refname:short)",
        "refs/heads",
        "refs/remotes",
    }

    zdiff_picker({
        prompt_title = "Zdiff: Select branch",
        command = command,
    })
end

-- Custom logic to select a commit to diff from with telescope
local function zdiff_commit()
    local command = {
        "git",
        "log",
        "--all",
        "--date=short",
        "--format=%h %d %s",
        "--date-order",
        "-n",
        "500",
    }

    zdiff_picker({
        prompt_title = "Zdiff: Select commit",
        command = command,
        get_ref = function(value) return value:match("^(%S+)") end,
    })
end

-- Create local keymaps on attach to a zdiff buffer
local function on_attach(bufnr)
    local function keymap(lhs, rhs, opts, mode)
        mode = mode or "n"
        opts = type(opts) == "string" and { desc = opts } or opts
        opts.buffer = bufnr
        opts.silent = true
        vim.keymap.set(mode, lhs, rhs, opts)
    end

    keymap("o", "<cmd>ZdiffOpen<cr>", "Open source under cursor")
    keymap("<CR>", "<cmd>ZdiffToggle<cr>", "Toggle file under cursor")
    keymap("R", "<cmd>ZdiffRefresh<cr>", "Reload current comparison")
    keymap("q", "<cmd>bdelete<cr>", "Close diff")
end

vim.api.nvim_create_autocmd("FileType", {
    pattern = "zdiff",
    callback = function(event) on_attach(event.buf) end,
})

return {
    "martindur/zdiff.nvim",
    cmd = "Zdiff",
    keys = {
        { "<leader>gdd", "<cmd>Zdiff<cr>", desc = "Git diff uncommitted" },
        { "<leader>gdb", zdiff_branch, desc = "Git diff against a branch" },
        { "<leader>gdc", zdiff_commit, desc = "Git diff against a commit" },
    },
}
