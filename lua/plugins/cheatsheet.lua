-- curated cheat sheet popup
return {
  "nvim-lua/plenary.nvim",
  lazy = true,
  init = function()
    local cheatsheet = [[
Keys            Action
─────────────────────────────────────────────────────
Ctrl-p          Find files (Telescope)
Ctrl-g          Grep file contents (Telescope)
Space k         Show this cheatsheet
]]

    vim.keymap.set("n", "<leader>k", function()
      local width = 50
      local height = 8
      local editor_width = vim.o.columns
      local editor_height = vim.o.lines - vim.o.cmdheight
      local buf = vim.api.nvim_create_buf(false, true)
      vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(cheatsheet, "\n"))
      vim.api.nvim_buf_set_option(buf, "bufhidden", "wipe")
      vim.api.nvim_buf_set_option(buf, "modified", false)
      local win = vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = math.floor((editor_height - height) / 2),
        col = math.floor((editor_width - width) / 2),
        style = "minimal",
        border = "single",
      })
      vim.keymap.set("n", "q", function()
        if vim.api.nvim_win_is_valid(win) then vim.api.nvim_win_close(win, false) end
      end, { buffer = buf, nowait = true })
      vim.keymap.set("n", "<Esc>", function()
        if vim.api.nvim_win_is_valid(win) then vim.api.nvim_win_close(win, false) end
      end, { buffer = buf, nowait = true })
    end, { desc = "Show cheatsheet" })
  end,
}
