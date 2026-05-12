-- curated cheat sheet popup
return function()
  local cheatsheet = [[
Keys            Action
─────────────────────────────────────────────────────
Space p         Toggle file explorer
Space P         Refocus file explorer (when hidden behind a file)
Space g         Open LazyGit (Git UI — stage, commit, branch, diff)
Space t         Toggle terminal (horizontal split)
Ctrl-p          Find files (Telescope)
Ctrl-g          Grep file contents (Telescope)
K               Hover documentation
gd              Go to definition
gr              Go to references
gi              Go to implementation
Space rn        Rename symbol
Space ca        Code action
[d / ]d         Prev / Next diagnostic
Space e         Show line diagnostics
Tab             Accept completion (cmp / minuet AI)
Ctrl-Space      Trigger completion manually
Space f         Format buffer (ruff for Python, stylua for Lua)
Space k         Show this cheatsheet

── file explorer (nvim-tree) ────────────────────────
a               Create file (suffix / to create a directory)
r               Rename
d               Delete
x / c / p       Cut / Copy / Paste
/               Fuzzy find files in tree
q / Esc         Close tree

── setup ────────────────────────────────────────────
pip install ruff basedpyright        Python LSPs
:MasonInstall lua-language-server stylua   Lua
]]

  vim.keymap.set("n", "<leader>k", function()
    local width = 60
    local height = 24
    local editor_width = vim.o.columns
    local editor_height = vim.o.lines - vim.o.cmdheight
    local buf = vim.api.nvim_create_buf(false, true)
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(cheatsheet, "\n"))
    vim.bo[buf].bufhidden = "wipe"
    vim.bo[buf].modified = false
    vim.bo[buf].filetype = "markdown"
    vim.bo[buf].modifiable = false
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
end
