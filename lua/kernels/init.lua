local M = {}

function M.setup(opts)
    -- load defaults or apply user config
    require("kernels.config").setup(opts or {})

    vim.api.nvim_create_user_command("ExportNote", function()
        require("kernels.export").export_current_note()
    end, { desc = "Export the current note to PDF" })

    vim.api.nvim_create_user_command("KernelsDailyNote", function()
        require("kernels.daily-notes").open_and_archive()
    end, { desc = "Open today's daily note" })
end

return M
