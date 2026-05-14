-- keybinding discovery popup
return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "modern",
    spec = {
      { "<leader>p",  group = "file explorer" },
      { "<leader>P",  group = "file explorer" },
      { "<leader>g",  group = "git" },
      { "<leader>t",  group = "terminal" },
      { "<leader>k",  group = "cheatsheet" },
      { "<leader>f",  group = "format" },
      { "<leader>r",  group = "refactor" },
      { "<leader>c",  group = "code" },
      { "<leader>e",  desc = "toggle diagnostics" },
    },
  },
}
