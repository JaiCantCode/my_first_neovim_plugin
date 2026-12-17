-- Remembers the last colorscheme between Neovim sessions.
-- Saved in Neovim's state folder (usually ~/.local/state/nvim/ColorThePencils/),
-- and doesn't get wiped when lazy.nvim updates the plugin.

local M = {}

local dir = vim.fn.stdpath("state") .. "/ColorThePencils"
local file = dir .. "/last_color"

function M.save(color)
    vim.fn.mkdir(dir, "p")
    local f = io.open(file, "w")
    if not f then
        vim.notify("ColorThePencils: couldn't save color to " .. file, vim.log.levels.WARN)
        return
    end
    f:write(color)
    f:close()
end

function M.load()
    local f = io.open(file, "r")
    if not f then
        return nil -- nothing saved yet (first run)
    end
    local color = f:read("*a")
    f:close()
    color = vim.trim(color or "")
    return color ~= "" and color or nil
end

return M
