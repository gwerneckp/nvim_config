-- catppuccin-mocha: deep black background, vibrant colors
return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000,
  opts = {
    flavour = "mocha",
    background = {
      light = "latte",
      dark = "mocha",
    },
    transparent_background = false,
    show_end_of_buffer = false,
    dim_inactive = { enabled = false },
    color_overrides = {
      mocha = {
        base = "#000000",
        mantle = "#000000",
        crust = "#000000",
      },
    },
    default_style = {
      keywords = { italic = true },
      functions = { bold = true },
    },
    styles = {
      comments = { "italic" },
      functions = { "bold" },
      keywords = { "italic" },
      strings = { "bold" },
      variables = { "bold" },
      types = { "bold", "italic" },
      numbers = { "bold" },
    },
    integrations = {
      cmp = true,
      telescope = true,
      indent_blankline = { enabled = true },
      native_lsp = { enabled = true },
    },
  },
  init = function()
    vim.cmd.colorscheme("catppuccin-mocha")
  end,
}
