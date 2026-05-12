-- file finding & grep
return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    { "<C-p>", "<cmd>Telescope find_files<CR>", desc = "Find files" },
    { "<C-g>", "<cmd>Telescope live_grep<CR>", desc = "Grep files" },
  },
  opts = {
    defaults = {
      layout_strategy = "horizontal",
      layout_config = { preview_width = 0.5 },
    },
  },
}
