-- clean, professional cheat sheet popup
local cheatsheet = [[
  NAVIGATION
  ───────────────────────────────────────
  Space p        Toggle file explorer
  Space P / q    Focus file explorer
  Ctrl-p         Find files (Telescope)

  SEARCH
  ───────────────────────────────────────
  Ctrl-g         Grep file contents (Telescope)
  /              Fuzzy find in file tree

  LSP
  ───────────────────────────────────────
  K              Hover documentation
  gd             Go to definition
  gr             Go to references
  gi             Go to implementation
  Space rn       Rename symbol
  Space ca       Code action
  [d / ]d        Prev / Next diagnostic
  Space e        Toggle diagnostics
  Space f        Format buffer (ruff / stylua)

  COMPLETION
  ───────────────────────────────────────
  Tab            Accept completion (cmp / minuet)
  Ctrl-Space     Trigger completion manually

  UTILITIES
  ───────────────────────────────────────
  Space g        Open LazyGit
  Space t        Toggle terminal (horizontal)
  Space k        Show this cheatsheet

  FILE EXPLORER
  ────────────────────────────────────────
  a              Create file (/ suffix = dir)
  r              Rename
  d              Delete
  x / c / p      Cut / Copy / Paste
  q / Esc        Close tree

  SETUP
  ────────────────────────────────────────
  pip install ruff basedpyright           Python LSPs
  :MasonInstall lua-language-server stylua  Lua tools
]]

local function toggle()
  local width = 52
  local height = 32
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
    border = {
      { "╭", "FloatBorder" },
      { "─", "FloatBorder" },
      { "╮", "FloatBorder" },
      { "│", "FloatBorder" },
      { "╰", "FloatBorder" },
      { "─", "FloatBorder" },
      { "╯", "FloatBorder" },
      { "│", "FloatBorder" },
    },
    title = " CHEATSHEET ",
    title_pos = "center",
    noautocmd = true,
  })

  vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#6c7086" })
  vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#1e1e2e" })

  vim.keymap.set("n", "q", function()
    if vim.api.nvim_win_is_valid(win) then vim.api.nvim_win_close(win, false) end
  end, { buffer = buf, nowait = true })
  vim.keymap.set("n", "<Esc>", function()
    if vim.api.nvim_win_is_valid(win) then vim.api.nvim_win_close(win, false) end
  end, { buffer = buf, nowait = true })
end

return {
  "cheatsheet",
  virtual = true,
  keys = {
    { "<leader>k", toggle, desc = "Show cheatsheet" },
  },
}
