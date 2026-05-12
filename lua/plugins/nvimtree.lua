return {
  "nvim-tree/nvim-tree.lua",
  version = "*",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = {
    { "<leader>p", "<cmd>NvimTreeToggle<CR>", desc = "Toggle file explorer" },
    { "<leader>P", "<cmd>NvimTreeFocus<CR>", desc = "Focus file explorer" },
  },
  opts = {
    view = {
      width = 35,
      side = "left",
    },
    git = {
      enable = true,
    },
    renderer = {
      indent_markers = {
        enable = true,
      },
    },
    actions = {
      open_file = {
        quit_on_open = false,
      },
    },
  },
}
