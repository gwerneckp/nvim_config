-- LazyGit integration: opens lazygit in a floating terminal
return {
  "kdheepak/lazygit.nvim",
  keys = {
    { "<leader>g", "<cmd>LazyGit<CR>", desc = "Open LazyGit (Git UI)" },
  },
}
