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
        base = "#000000", -- Pure black background
        mantle = "#0B0B0B", -- Slightly lighter
        crust = "#151515",  -- Slightly lighter than mantle
      },
    },
    custom_highlights = function()
      return {
        -- VS Code "Dark 2026" Syntax Palette (The "Focus" Refresh)
        ["@function"] = { fg = "#D2A8FF" }, -- Light Purple
        ["@function.builtin"] = { fg = "#D2A8FF" },
        ["@function.method"] = { fg = "#D2A8FF" },
        ["@keyword"] = { fg = "#FF7B72" }, -- Salmon/Red (Modern Keyword)
        ["@keyword.function"] = { fg = "#FF7B72" },
        ["@keyword.return"] = { fg = "#FF7B72" },
        ["@keyword.conditional"] = { fg = "#FF7B72" },
        ["@keyword.repeat"] = { fg = "#FF7B72" },
        ["@variable"] = { fg = "#79C0FF" }, -- Bright Sky Blue
        ["@variable.parameter"] = { fg = "#FFA657" }, -- Distinct Orange for Parameters
        ["@variable.member"] = { fg = "#79C0FF" },
        ["@variable.builtin"] = { fg = "#79C0FF" },
        ["@string"] = { fg = "#A5D6FF" }, -- Light Blue Strings
        ["@comment"] = { fg = "#8B949E", italic = true }, -- Muted Gray
        ["@type"] = { fg = "#FFA198" }, -- Soft Red/Pink for Types
        ["@type.builtin"] = { fg = "#FFA198" },
        ["@number"] = { fg = "#79C0FF" },
        ["@constant"] = { fg = "#79C0FF" },
        ["@property"] = { fg = "#79C0FF" },
        ["@operator"] = { fg = "#79C0FF" },
        ["@punctuation.delimiter"] = { fg = "#79C0FF" },
        ["@punctuation.bracket"] = { fg = "#79C0FF" },

        -- Standard Groups fallback for Dark 2026
        Function = { fg = "#D2A8FF" },
        Keyword = { fg = "#FF7B72" },
        Conditional = { fg = "#FF7B72" },
        Repeat = { fg = "#FF7B72" },
        Statement = { fg = "#FF7B72" },
        String = { fg = "#A5D6FF" },
        Comment = { fg = "#8B949E", italic = true },
        Type = { fg = "#FFA198" },
        Number = { fg = "#79C0FF" },
        Constant = { fg = "#79C0FF" },
        Identifier = { fg = "#79C0FF" },
        Operator = { fg = "#79C0FF" },
      }
    end,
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
