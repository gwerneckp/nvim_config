-- keybinding discovery popup
local help = [[
`<leader>ua` Toggle AI autocompletion
`<leader>uE` Enable AI
`<leader>uD` Disable AI
]]

return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "modern",
    spec = {
      { "<leader>f",  group = "find" },
      { "<leader>p",  group = "file explorer" },
      { "<leader>P",  group = "file explorer" },
      { "<leader>g",  group = "git" },
      { "<leader>t",  group = "terminal" },
      { "<leader>r",  group = "run" },
      { "<leader>rr", desc = "run task" },
      { "<leader>rf", desc = "run file" },
      { "<leader>rt", desc = "toggle task list" },
      { "<leader>rn", desc = "rename" },
      { "<leader>c",  group = "code" },
      { "<leader>cf", desc = "format" },
      { "<leader>ca", desc = "code action" },
      { "<leader>cr", desc = "references" },
      { "<leader>cs", desc = "signature help" },
      { "<leader>co", desc = "document symbols" },
      { "<leader>/",  desc = "toggle comment" },
      { "<leader>e",  desc = "toggle diagnostics" },
      { "<leader>u",  group = "utility" },
      { "<leader>ua", desc = "toggle AI autocompletion" },
      { "<leader>uE", desc = "enable AI" },
      { "<leader>uD", desc = "disable AI" },
    },
  },
  keys = {
    { "<leader>ua", "<cmd>AIToggle<CR>",  desc = "toggle AI autocompletion", mode = "n" },
    { "<leader>uE", "<cmd>AIEnable<CR>",  desc = "enable AI",               mode = "n" },
    { "<leader>uD", "<cmd>AIDisable<CR>", desc = "disable AI",              mode = "n" },
  },
}
