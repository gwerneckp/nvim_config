-- editor options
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

-- colorscheme
vim.opt.termguicolors = true
vim.opt.background = "dark"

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
  end,
})
