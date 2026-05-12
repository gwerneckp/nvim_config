return {
  "akinsho/toggleterm.nvim",
  version = "*",
  keys = {
    { "<leader>t", "<cmd>ToggleTerm<CR>", desc = "Toggle terminal" },
  },
  opts = {
    size = 12,
    open_mapping = false, -- we use our own keybind
    direction = "horizontal",
  },
}
