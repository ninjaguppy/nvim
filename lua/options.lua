--set options for line wrapping:
vim.opt.textwidth = 80
vim.opt.foldenable = false

vim.opt.timeoutlen = 0

-- Turn on spell-check by default
vim.opt.spell = true

-- Keep added words (zg/zw) in the config repo so they sync across machines
vim.opt.spellfile = vim.fn.stdpath("config") .. "/spell/en.utf-8.add"

-- Toggle spell-check with <Space> + S
vim.keymap.set("n", "<Leader>S", ":set spell!<CR>", { desc = "Toggle spell check", silent = true })

local autocorrect_ns = vim.api.nvim_create_namespace("autocorrect-visible")

-- Fix the misspelled word under the cursor, or else the nearest one before it
-- on screen, with the first suggestion; the cursor stays where it was.
local function autocorrect_visible()
    local original_spell = vim.wo.spell
    vim.wo.spell = true -- spellbadword() and [s need it

    local top_line = vim.fn.line("w0")
    local bot_line = vim.fn.line("w$")

    -- 1. The word directly under/at the cursor
    if vim.fn.spellbadword()[1] ~= "" then
        vim.cmd("normal! 1z=")
        vim.wo.spell = original_spell
        return
    end

    -- 2. Remember the cursor with an extmark (it follows the text when the
    --    correction changes the line's length; a mark would not, and would
    --    overwrite one of the user's marks)
    local pos = vim.api.nvim_win_get_cursor(0)
    local mark = vim.api.nvim_buf_set_extmark(0, autocorrect_ns, pos[1] - 1, pos[2], {})

    -- 3. Jump back to the previous misspelled word and fix it if it is on screen
    if pcall(vim.cmd, "normal! [s") then
        local target_line = vim.fn.line(".")
        if target_line >= top_line and target_line <= bot_line then
            vim.cmd("normal! 1z=")
        end
    end

    -- 4. Restore the cursor and the spell option
    local back = vim.api.nvim_buf_get_extmark_by_id(0, autocorrect_ns, mark, {})
    vim.api.nvim_buf_del_extmark(0, autocorrect_ns, mark)
    vim.api.nvim_win_set_cursor(0, { back[1] + 1, back[2] })
    vim.wo.spell = original_spell
end

-- Normal mode keymap
vim.keymap.set("n", "<C-n>", autocorrect_visible, { desc = "Autocorrect spelling on screen", silent = true })

-- Insert mode keymap: <C-g>u first, so the correction is its own undo step.
-- (The old version ran `normal! <C-g>u`, which :normal reads as the literal
-- keys < C - g > u, the last of which is undo.)
vim.keymap.set("i", "<Plug>(autocorrect-visible)", autocorrect_visible)
vim.keymap.set("i", "<C-n>", "<C-g>u<Plug>(autocorrect-visible)",
    { desc = "Autocorrect spelling on screen", silent = true, remap = true })
