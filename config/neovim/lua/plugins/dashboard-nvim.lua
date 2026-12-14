local icons = require("icons").updates

local function git_branch()
    local ok, result = pcall(
        function()
            return vim.system(
                { "git", "branch", "--show-current" },
                { text = true, cwd = vim.fn.getcwd() }
            ):wait(500)
        end
    )

    if not ok or result.code ~= 0 then
        return nil
    end

    local branch = vim.trim(result.stdout or "")
    return branch ~= "" and branch or nil
end

return {
    {
        "nvimdev/dashboard-nvim",
        -- Only load when nvim is started with no arguments
        event = function()
            return vim.fn.argc(-1) == 0 and { "VimEnter" } or {}
        end,
        cmd = "Dashboard",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
            "amansingh-afk/milli.nvim",
        },
        config = function()
            -- Generate the dashboard contents
            local function item(icon, desc, key, action)
                return {
                    icon = icon .. "  ",
                    icon_hl = "Function",
                    desc = desc,
                    desc_hl = "String",
                    key = key,
                    key_hl = "Number",
                    key_format = " [%s]",
                    action = action,
                }
            end

            local contents = {
                item("", "Find File", "f", "Telescope find_files"),
                item("", "Search Content", "c", "Telescope live_grep"),
                item("", "New File", "n", "enew | startinsert"),
                item("", "Recent Files", "r", "Telescope oldfiles"),
                item(
                    "",
                    "Neovim Config",
                    "C",
                    function()
                        require("telescope.builtin").find_files({
                            cwd = vim.fn.stdpath("config"),
                        })
                    end
                ),
                item(icons.lazy, "Neovim Plugins", "L", "Lazy"),
                item(icons.mason, "Mason Packages", "M", "Mason"),
                item("󰈆", "Quit", "q", "qa"),
            }

            -- Parse the footer
            local cwd = vim.fn.fnamemodify(vim.fn.getcwd(), ":~")
            local footer = { "", "  " .. cwd }

            local branch = git_branch()
            if branch then
                footer[#footer] = footer[#footer] .. "  ⸱    " .. branch
            end

            local v = vim.version()
            footer[#footer + 1] = ""
            footer[#footer + 1] = ("nvim v%d.%d.%d"):format(v.major, v.minor, v.patch)

            require("dashboard").setup({
                theme = "doom",
                hide = { statusline = true, tabline = true, winbar = true },
                config = {
                    header = require("milli").load({ splash = "neovim" }).frames[1],
                    center = contents,
                    footer = footer,
                    vertical_center = true,
                },
            })

            require("milli").dashboard({ splash = "neovim", loop = true })
        end,
    },
}
