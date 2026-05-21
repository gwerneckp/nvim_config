-- gc to comment/uncomment lines
return {
  "numToStr/Comment.nvim",
  keys = {
    { "gc", mode = { "n", "v" }, desc = "Toggle comment" },
    { "gb", mode = { "n", "v" }, desc = "Toggle comment (block)" },
    { "<leader>/", function() require("Comment.api").toggle.linewise.current() end, desc = "Toggle comment", mode = "n" },
    { "<leader>/", "<ESC><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>", desc = "Toggle comment", mode = "v" },
  },
  opts = {},
}
