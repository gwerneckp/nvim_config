-- file finding & grep
return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    { "<C-p>",      "<cmd>Telescope find_files<CR>",  desc = "Find files" },
    { "<C-g>",      "<cmd>Telescope live_grep<CR>",   desc = "Grep files" },
    { "<leader>ff", "<cmd>Telescope find_files<CR>",  desc = "Find files" },
    { "<leader>fg", "<cmd>Telescope live_grep<CR>",   desc = "Live grep" },
    { "<leader>fb", "<cmd>Telescope buffers<CR>",     desc = "Buffers" },
    { "<leader>fh", "<cmd>Telescope help_tags<CR>",   desc = "Help tags" },
    { "<leader>fr", "<cmd>Telescope oldfiles<CR>",    desc = "Recent files" },
  },
  opts = {
    defaults = {
      layout_strategy = "horizontal",
      layout_config = { preview_width = 0.5 },
    },
  },
}
