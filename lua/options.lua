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

local function autocorrect_visible()
    -- Save the current spell check state
    local original_spell = vim.opt.spell:get()

    -- Temporarily turn on spell checking so vim.fn.spellbadword() and [s work
    vim.opt.spell = true

    -- Get top and bottom lines of the visible screen area
    local top_line = vim.fn.line("w0")
    local bot_line = vim.fn.line("w$")

    -- Function cleanup to restore original spell state when we return
    local function finish()
        vim.opt.spell = original_spell
    end

    -- 1. Check if the word directly under/at the cursor is misspelled
    local bad = vim.fn.spellbadword()[1]
    if bad ~= "" then
        vim.cmd("normal! 1z=")
        finish()
        return
    end

    -- 2. Save current cursor position
    vim.cmd("normal! mz")

    -- 3. Jump backward to previous misspelled word
    local ok = pcall(vim.cmd, "normal! [s")
    if ok then
        local target_line = vim.fn.line(".")
        -- Only apply correction if the misspelled word is within the visible screen area
        if target_line >= top_line and target_line <= bot_line then
            vim.cmd("normal! 1z=")
        end
    end

    -- 4. Restore original cursor position and spell option state
    vim.cmd("normal! `z")
    finish()
end

-- Normal mode keymap
vim.keymap.set("n", "<C-n>", autocorrect_visible, { desc = "Autocorrect spelling on screen", silent = true })

-- Insert mode keymap
vim.keymap.set("i", "<C-n>", function()
    vim.cmd("normal! <C-g>u")
    autocorrect_visible()
end, { desc = "Autocorrect spelling on screen", silent = true })
