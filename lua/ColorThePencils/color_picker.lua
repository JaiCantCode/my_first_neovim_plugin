local pickers = require "telescope.pickers"
local finders = require "telescope.finders"
local actions = require('telescope.actions')
local action_state = require('telescope.actions.state')
local conf = require("telescope.config").values
local storage = require("ColorThePencils.storage")

local function apply(color)
    pcall(vim.cmd.colorscheme, color)
end

local colorwhichpencils = function (opts)
    opts = opts or {}

    -- Remember what we started with so cancelling can put it back
    local original = vim.g.colors_name
    local confirmed = false

    -- Preview: switch colors while moving through the list, without saving
    local function preview(bufnr, move)
        move(bufnr)
        local selected = action_state.get_selected_entry()
        if selected then
            apply(selected[1])
        end
    end
    local function next_color(bufnr) preview(bufnr, actions.move_selection_next) end
    local function prev_color(bufnr) preview(bufnr, actions.move_selection_previous) end

    pickers.new(opts, {
        prompt_title = "Choose Which Pencil",
        finder = finders.new_table(vim.fn.getcompletion("", "color")),
        sorter = conf.generic_sorter(opts),
        attach_mappings = function(bufnr, map)
            -- Enter: apply and save, so it's used next time Neovim opens
            actions.select_default:replace(function()
                local selection = action_state.get_selected_entry()
                confirmed = true
                actions.close(bufnr)
                if selection then
                    apply(selection[1])
                    storage.save(selection[1])
                end
            end)

            -- Esc / Ctrl-c: go back to the color you had before opening the picker
            actions.close:enhance({
                post = function()
                    if not confirmed and original then
                        apply(original)
                    end
                end,
            })

            map("i", "<Down>", next_color)
            map("i", "<Up>", prev_color)

            return true
        end,
        layout_config = {
            width = 0.15,   -- 15% of the editor width
            height = 0.8,   -- 80% of the editor height
            prompt_position = "top",
            anchor = "E",
        },
    }):find()
end

function ColorWhichPencils()
    colorwhichpencils()
end
