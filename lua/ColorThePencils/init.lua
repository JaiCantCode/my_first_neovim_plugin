local m = {}
local storage = require("ColorThePencils.storage")
require("ColorThePencils.color_picker")
require("ColorThePencils.transparency_picker")

local DEFAULT_COLOR = "gruvbox"

-- Apply a colorscheme without crashing startup if it's missing
local function apply(color)
    return pcall(vim.cmd.colorscheme, color)
end

-- Load the last color picked with :ColorWhichPencils
local saved = storage.load()
if not (saved and apply(saved)) then
    apply(DEFAULT_COLOR)
end

vim.api.nvim_create_user_command('ColorWhichPencils', function()
    ColorWhichPencils()
end, {})

vim.api.nvim_create_user_command('TransparentMyPencils', function ()
    TransparentMyPencils()
end, {})

vim.keymap.set("n", "<leader>cwp", vim.cmd.ColorWhichPencils)
vim.keymap.set("n", "<leader>tmp", vim.cmd.TransparentMyPencils)


return m
