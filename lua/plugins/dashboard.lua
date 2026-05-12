-- minimalist dashboard
return {
  "nvimdev/dashboard-nvim",
  lazy = false,
  opts = {
    theme = "doom",
    hide = { statusline = true, tabline = true, winbar = true },
    config = {
      header = {
        "",
        "      ╭──────────────────────────╮",
        "      │     n e o v i m          │",
        "      ╰──────────────────────────╯",
        "",
      },
      center = {
        { desc = "Show cheatsheet   Space k", key = "k", action = "lua vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('<leader>k', true, false, true), 'n', true)" },
      },
      footer = {
        "",
        "  crafted with care by Gabriel Werneck",
        "",
      },
    },
  },
}
