return {
  "nvim-tree/nvim-tree.lua",
  version = "*",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = {
    { "<leader>p", "<cmd>NvimTreeFocus<CR>", desc = "Focus file explorer" },
    { "<leader>P", "<cmd>NvimTreeClose<CR>", desc = "Close file explorer" },
    { "<leader>q", "<cmd>q!<CR>", desc = "Force quit" },
  },
  opts = {
    on_attach = function(bufnr)
      local api = require("nvim-tree.api")
      local function opts(desc)
        return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
      end
      api.config.mappings.default_on_attach(bufnr)
      vim.keymap.set("n", "P", api.tree.close, opts("Close"))
      vim.keymap.set("n", "<C-p>", "<cmd>wincmd p<CR>", opts("Back to Focus"))
      vim.keymap.set("n", "p", api.fs.paste, opts("Paste"))
    end,
    view = {
      width = 35,
      side = "left",
    },
    git = {
      enable = true,
    },
    renderer = {
      highlight_git = true,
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
  config = function(_, opts)
    require("nvim-tree").setup(opts)

    local function set_highlights()
      -- Folder highlights (White when no changes)
      vim.api.nvim_set_hl(0, "NvimTreeFolderName", { fg = "#FFFFFF" })
      vim.api.nvim_set_hl(0, "NvimTreeOpenedFolderName", { fg = "#FFFFFF", bold = true })
      vim.api.nvim_set_hl(0, "NvimTreeEmptyFolderName", { fg = "#FFFFFF" })
      vim.api.nvim_set_hl(0, "NvimTreeFolderIcon", { fg = "#FFFFFF" })

      -- Git Highlights (Blue for changes)
      local blue = "#89b4fa" -- Catppuccin Blue
      vim.api.nvim_set_hl(0, "NvimTreeGitDirty", { fg = blue })
      vim.api.nvim_set_hl(0, "NvimTreeGitStaged", { fg = blue })
      vim.api.nvim_set_hl(0, "NvimTreeGitNew", { fg = blue })
    end

    set_highlights()

    -- Re-apply on colorscheme change
    vim.api.nvim_create_autocmd("ColorScheme", {
      callback = set_highlights,
    })
  end,
}
