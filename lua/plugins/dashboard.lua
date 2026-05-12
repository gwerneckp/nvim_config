-- minimalist dashboard
return {
  "nvimdev/dashboard-nvim",
  lazy = false,
  opts = {
    theme = "doom",
    hide = { statusline = true, tabline = true, winbar = true },
    config = {
      header = { "", "", "", "", "", "", "", "" },
      center = {
        { desc = "Show cheatsheet   Space k", action = "echo 'press Space k'" },
      },
      footer = {
        "",
        "crafted with care by Gabriel Werneck",
        "",
      },
    },
  },
}
