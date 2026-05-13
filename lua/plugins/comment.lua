-- gc to comment/uncomment lines
return {
  "numToStr/Comment.nvim",
  keys = {
    { "gc", mode = { "n", "v" }, desc = "Toggle comment" },
    { "gb", mode = { "n", "v" }, desc = "Toggle comment (block)" },
  },
  opts = {},
}
