local M = {}

-- Status of Mason updates
local mason_updates = { outdated = {}, checking = false, hooked = false }

--- Get the Mason registry
local function get_registry()
    pcall(
        function()
            require("lazy").load({ plugins = { "mason.nvim" } })
        end
    )
    local ok, registry = pcall(require, "mason-registry")
    return ok and registry or nil
end

--- Update list of outdated packages using the current registry
local function recompute_mason_outdated()
    local registry = get_registry()
    if not registry then
        return
    end

    local outdated = {}
    for _, pkg in ipairs(registry.get_installed_packages()) do
        local ok_v, installed = pcall(pkg.get_installed_version, pkg)
        local ok_l, latest = pcall(pkg.get_latest_version, pkg)
        if ok_v and ok_l and installed and latest and installed ~= latest then
            outdated[pkg.name] = {
                current_version = installed,
                latest_version = latest,
            }
        end
    end

    mason_updates.outdated = outdated
    require("lualine").refresh()
end

--- Add hooks to Mason events to update the list of outdated packages
local function hook_mason_events(registry)
    if mason_updates.hooked then
        return
    end
    mason_updates.hooked = true

    local function on_change()
        vim.schedule(recompute_mason_outdated)
    end

    registry:on("package:install:success", on_change)
    registry:on("package:uninstall:success", on_change)
    registry:on("update:success", on_change)
end

--- Update Mason's registry
M.check_mason_updates = function()
    if mason_updates.checking then
        return
    end

    local registry = get_registry()
    if not registry then
        return
    end
    hook_mason_events(registry)

    mason_updates.checking = true
    registry.update(function()
        mason_updates.checking = false
        vim.schedule(recompute_mason_outdated)
    end)
end

--- Count number of Mason packages with updates
M.mason_update_count = function()
    local n = vim.tbl_count(mason_updates.outdated)
    if n == 0 then
        return ""
    end
    return require("icons").mason_updates .. " " .. n
end

--- True if at least one Mason package has an update
M.mason_has_updates = function()
    return next(mason_updates.outdated) ~= nil
end

--- Timer to check for updates every hour
local timer = vim.uv.new_timer()
assert(timer, "Mason updates checker timer not initialised")
timer:start(60 * 60 * 1000, 60 * 60 * 1000, vim.schedule_wrap(M.check_mason_updates))

return M
