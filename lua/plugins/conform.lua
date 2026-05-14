return {
  "stevearc/conform.nvim",
  keys = {
    {
      "<leader>f",
      function()
        local ok, err = pcall(require("conform").format, { async = true })
        if not ok then
          vim.notify("Format: " .. err, vim.log.levels.WARN)
        end
      end,
      desc = "Format buffer (ruff)",
    },
  },
  opts = {
    formatters_by_ft = {
      python = { "ruff_fmt" },
      lua = { "stylua" },
    },
    default_format_opts = { quiet = true },
  },
}
