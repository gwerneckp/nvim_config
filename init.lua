require("core.options")
require("core.keymaps")
require("core.lazy")
require("core.statusline")

require("lazy").setup({
  require("plugins.dashboard"),
  require("plugins.telescope"),
  require("plugins.cheatsheet"),
  require("plugins.navhints"),
})




