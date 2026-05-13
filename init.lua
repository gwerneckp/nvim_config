require("core.options")
require("core.keymaps")
require("core.lazy")
require("core.statusline")

require("lazy").setup({
  require("plugins.dashboard"),
  require("plugins.nvimtree"),
  require("plugins.lazygit"),
  require("plugins.terminal"),
  require("plugins.telescope"),
  require("plugins.whichkey"),
  require("plugins.comment"),
  require("plugins.lsp"),
  require("plugins.colorscheme"),
  require("plugins.minuet"),
  require("plugins.autopairs"),
})

-- cheatsheet and navhints are loaded directly (not through lazy)
-- because they define setup functions, not lazy specs
require("plugins.cheatsheet")
require("plugins.navhints")()
