-- simple statusline with filename + mode on the left,
-- action hints shown above it in the command area
local hints = {
  n = "d delete  c change  y copy  p paste  u undo  Ctrl-r redo  / search",
  i = "Esc normal  Ctrl-c exit  Tab complete",
  v = "d delete  y copy  c change  > indent  < unindent  :w save",
}

-- statusline: just filename and mode, clean
local function mode_str()
  local m = vim.fn.mode()
  if m == "n" then return "NORMAL"
  elseif m == "i" then return "INSERT"
  elseif m == "v" or m == "V" or m == "\22" then return "VISUAL"
  elseif m == "c" then return "COMMAND"
  elseif m == "t" then return "TERMINAL"
  else return "---"
  end
end

vim.opt.statusline = [[%!v:lua.StatusLine()]]
_G.StatusLine = function()
  local fname = vim.fn.expand("%:t")
  if fname == "" then fname = "[No Name]" end
  local mod = vim.bo.modified and " [+]" or ""
  return " %f" .. mod .. " %=" .. mode_str() .. " "
end

vim.opt.laststatus = 2
vim.opt.showmode = false

-- show hints above statusline in the command area (plain grey, no colors)
local group = vim.api.nvim_create_augroup("hints_echo", { clear = true })

local function echo_hints()
  local m = vim.fn.mode()
  local h = hints[m]
  if h then
    vim.api.nvim_echo({ { h, "Comment" } }, false, {})
  else
    vim.api.nvim_echo({ { "" } }, false, {})
  end
end

vim.api.nvim_create_autocmd({ "CursorMoved", "InsertEnter", "InsertLeave", "BufEnter" }, {
  group = group,
  callback = echo_hints,
})

-- also on startup
vim.schedule(echo_hints)
