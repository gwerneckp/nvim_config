return {
  "stevearc/overseer.nvim",
  opts = {
    templates = { "builtin" },
  },
  keys = {
    { "<leader>rr", "<cmd>OverseerRun<CR>", desc = "Run task" },
    { "<leader>rt", "<cmd>OverseerToggle<CR>", desc = "Toggle task list" },
    { "<leader>rf", function()
      local overseer = require("overseer")
      local ft = vim.bo.filetype
      local filename = vim.fn.expand("%:t")
      local task_name = "Run " .. filename
      local cmd
      local args = { vim.fn.expand("%") }

      if ft == "python" then
        cmd = "python3"
      elseif ft == "javascript" or ft == "typescript" then
        cmd = "node"
      elseif ft == "lua" then
        cmd = "lua"
      end

      if cmd then
        -- Stop existing task with the same name if it exists
        local tasks = overseer.list_tasks({ name = task_name })
        for _, t in ipairs(tasks) do
          t:dispose(true)
        end

        local task = overseer.new_task({
          name = task_name,
          cmd = { cmd },
          args = args,
          components = {
            { "on_output_summarize", max_lines = 10 },
            { "open_output", direction = "vertical", focus = false },
            "default",
          },
        })
        task:start()
      else
        vim.notify("No run command configured for filetype: " .. ft, vim.log.levels.WARN)
      end
    end, desc = "Run current file" },
  },
}
