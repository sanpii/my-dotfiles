require('mini.statuscolumn').setup()

require('mini.trailspace').setup()
vim.api.nvim_create_autocmd({'BufWritePre'}, {
    callback = MiniTrailspace.trim,
})

function hi(group, color)
    vim.api.nvim_set_hl(0, group, { fg = color })
end

local colors = require('tango-dark.colors').setup()

hi('MiniIconsAzure', colors.blue)
hi('MiniIconsOrange', colors.yellow)
hi('MiniIconsBlue', colors.light_blue)
hi('MiniIconsCyan', colors.cyan)
hi('MiniIconsGreen', colors.light_green)
hi('MiniIconsGrey', colors.gray)
hi('MiniIconsPurple', colors.purple)
hi('MiniIconsRed', colors.light_red)
hi('MiniIconsYellow', colors.light_yellow)

local ns = vim.api.nvim_create_namespace('my.dir.classify')

function virt_text(name)
    local type = string.sub(name, -1) == '/' and 'directory' or 'file'
    local icon_hl = type == 'directory' and 'MiniIconsBlue' or 'MiniIconsYellow'
    local icon = require('mini.icons').get(type, name)

    return { { icon, icon_hl }, { ' ' } }
end

vim.api.nvim_set_decoration_provider(ns, {
    on_win = function(_, _, buf)
        return vim.bo[buf].filetype == 'directory'
    end,
    on_range = function(_, _, buf, row)
        local extmarks = vim.api.nvim_buf_get_extmarks(buf, ns, {row, 0}, {row, 0})

        if #extmarks != 0
        then
            return
        end

        local name = vim.api.nvim_buf_get_lines(buf, row, row + 1, true)[1]

        local new_id = vim.api.nvim_buf_set_extmark(buf, ns, row, 0, {
            virt_text = virt_text(name),
            virt_text_pos = 'inline',
        })
    end,
})
