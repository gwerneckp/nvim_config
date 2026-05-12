-- statusline with coloured mode blocks + file info
--
-- NORMAL → blue, INSERT → green, VISUAL → mauve, COMMAND → peach, REPLACE → red

local mode_config = {
  n = { label = " NORMAL ", hl = "StatusNormal" },
  i = { label = " INSERT ", hl = "StatusInsert" },
  v = { label = " VISUAL ", hl = "StatusVisual" },
  V = { label = " VISUAL ", hl = "StatusVisual" },
  ["\22"] = { label = " VISUAL ", hl = "StatusVisual" },
  c = { label = " COMMAND ", hl = "StatusCommand" },
  t = { label = " TERMINAL ", hl = "StatusTerminal" },
  R = { label = " REPLACE ", hl = "StatusReplace" },
}

vim.opt.statusline = [[%!v:lua.StatusLine()]]
_G.StatusLine = function()
  local m = vim.fn.mode()
  local mc = mode_config[m] or { label = " --- ", hl = "StatusNormal" }

  local ai = ""

  local relpath = vim.fn.expand("%:~:.")
  if relpath == "" then relpath = "[No Name]" end
  local mod = vim.bo.modified and " 󰁨 " or ""

  -- LSP status
  local clients = vim.lsp.get_clients({ bufnr = 0 })
  local lsp_str = ""
  if #clients > 0 then
    local names = {}
    for _, cl in ipairs(clients) do
      table.insert(names, cl.name)
    end
    lsp_str = " 󰣇 " .. table.concat(names, ", ")
  end

  return string.format("%%#%s#%s%%* %s%s%%=%%#StatusLine#%s%s%%*", mc.hl, mc.label, relpath, mod, ai, lsp_str)
end

vim.opt.laststatus = 2
vim.opt.showmode = false

-- set up the mode highlight groups after ColorScheme loads
local mode_hl_defs = {
  StatusNormal   = { fg = "#1e1e2e", bg = "#89b4fa", bold = true },
  StatusInsert   = { fg = "#1e1e2e", bg = "#a6e3a1", bold = true },
  StatusVisual   = { fg = "#1e1e2e", bg = "#cba6f7", bold = true },
  StatusCommand  = { fg = "#1e1e2e", bg = "#fab387", bold = true },
  StatusTerminal = { fg = "#1e1e2e", bg = "#94e2d5", bold = true },
  StatusReplace  = { fg = "#1e1e2e", bg = "#f38ba8", bold = true },
}

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("StatuslineHL", { clear = true }),
  callback = function()
    vim.api.nvim_set_hl(0, "StatusLine", { bg = "#181825", fg = "#a6adc8" })
    for name, opts in pairs(mode_hl_defs) do
      vim.api.nvim_set_hl(0, name, opts)
    end
  end,
})
