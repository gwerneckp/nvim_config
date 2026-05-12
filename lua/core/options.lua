-- editor essentials
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.smartcase = true
vim.opt.clipboard = "unnamedplus"
vim.opt.mouse = "a"
vim.opt.undofile = true
vim.opt.swapfile = false
vim.opt.termguicolors = true
vim.opt.background = "dark"

-- UI polish
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "99999"
vim.opt.showmode = false
vim.opt.cmdheight = 1
vim.opt.pumblend = 10
vim.opt.winblend = 10
vim.opt.smoothscroll = true
vim.opt.splitkeep = "screen"
vim.opt.fillchars = {
  foldopen = "▾",
  foldclose = "▸",
  diff = "╱",
  eob = " ",                        -- no ~ characters past end of buffer
  horiz = "━",
  horizup = "┻",
  horizdown = "┳",
  vert = "┃",
  vertleft = "┫",
  vertright = "┣",
  verthoriz = "╋",
}

-- better completion menu behaviour
vim.opt.completeopt = { "menu", "menuone", "noselect" }

-- inlay hints (type hints from basedpyright)
pcall(function() vim.opt.inlayhints = true end)

-- wrap long diagnostics properly (used by virtual_lines wrap = true)
vim.opt.textwidth = 999999
vim.opt.wrapmargin = 0

-- bump up brightness of certain syntax groups (runs after any colorscheme loads)
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("ExtraPop", { clear = true }),
  callback = function()
    -- brighter strings, constants, and builtins
    vim.api.nvim_set_hl(0, "String", { bold = true })
    vim.api.nvim_set_hl(0, "Constant", { bold = true })
    vim.api.nvim_set_hl(0, "Number", { bold = true })
    vim.api.nvim_set_hl(0, "Boolean", { bold = true })
    vim.api.nvim_set_hl(0, "Character", { bold = true })
    vim.api.nvim_set_hl(0, "Type", { bold = true, italic = true })
    vim.api.nvim_set_hl(0, "Identifier", { bold = true })
    -- diagnostic virtual lines: subtle separator from real code
    vim.api.nvim_set_hl(0, "DiagnosticVirtualLineWarn", { fg = "#f9e2af", italic = true })
    vim.api.nvim_set_hl(0, "DiagnosticVirtualLineError", { fg = "#f38ba8", italic = true })
    vim.api.nvim_set_hl(0, "DiagnosticVirtualLineInfo", { fg = "#89b4fa", italic = true })
    vim.api.nvim_set_hl(0, "DiagnosticVirtualLineHint", { fg = "#a6e3a1", italic = true })
    -- completion menu: match catppuccin-mocha colours
    vim.api.nvim_set_hl(0, "Pmenu", { bg = "#1e1e2e", fg = "#cdd6f4" })
    vim.api.nvim_set_hl(0, "PmenuSel", { bg = "#45475a", fg = "#cdd6f4", bold = true })
    vim.api.nvim_set_hl(0, "PmenuSbar", { bg = "#313244" })
    vim.api.nvim_set_hl(0, "PmenuThumb", { bg = "#585b70" })
    -- cursorline: subtle so it doesn't distract
    vim.api.nvim_set_hl(0, "CursorLine", { bg = "#1a1a2e" })
    -- inlay hints: muted to sit behind the code quietly
    vim.api.nvim_set_hl(0, "LspInlayHint", { fg = "#585b70", italic = true })
    -- search: clear, bright, but not overwhelming
    vim.api.nvim_set_hl(0, "Search", { bg = "#f9e2af", fg = "#1e1e2e" })
    vim.api.nvim_set_hl(0, "IncSearch", { bg = "#fab387", fg = "#1e1e2e" })
    -- visual selection: subtle blue tint
    vim.api.nvim_set_hl(0, "Visual", { bg = "#313244" })
    vim.api.nvim_set_hl(0, "VisualNOS", { bg = "#313244" })
    -- substitute highlight
    vim.api.nvim_set_hl(0, "Substitute", { bg = "#f38ba8", fg = "#1e1e2e" })
    -- floating window borders
    vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#585b70" })
    -- sign column background to match black base
    vim.api.nvim_set_hl(0, "SignColumn", { bg = "#000000" })
    -- fold: subtle
    vim.api.nvim_set_hl(0, "Folded", { fg = "#585b70", bg = "#11111b" })
    vim.api.nvim_set_hl(0, "FoldColumn", { fg = "#585b70", bg = "#000000" })
  end,
})
