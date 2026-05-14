return {
  "hrsh7th/nvim-cmp",
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function()
    local cmp = require("cmp")
    cmp.setup({
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
      }),
      mapping = cmp.mapping.preset.insert({
        -- Unified Tab: handles both cmp and minuet-ai virtual text
        ["<Tab>"] = cmp.mapping(function(fallback)
          if vim.fn.pumvisible() == 1 then
            -- cmp menu is open: confirm the selected item
            cmp.confirm({ select = true })
          elseif pcall(require("minuet.virtualtext").action.is_visible)
            and require("minuet.virtualtext").action.is_visible() then
            -- minuet virtual text is visible: accept it
            require("minuet.virtualtext").action.accept()
          else
            fallback()
          end
        end, { "i", "s" }),
        ["<S-Tab>"] = cmp.mapping.select_prev_item(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
        ["<C-Space>"] = cmp.mapping.complete(),
      }),
      snippet = { expand = function(_) end },
      performance = {
        fetching_timeout = 2000,
      },
    })
  end,
}
