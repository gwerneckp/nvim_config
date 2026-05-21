return {
  "stevearc/conform.nvim",
  keys = {
    {
      "<leader>cf",
      function()        local conform = require("conform")
        local formatters = {}
        for _, f in ipairs(conform.list_formatters(0)) do
          if f.available then
            table.insert(formatters, f.name)
          end
        end

        conform.format({
          async = true,
          lsp_format = "fallback",
          timeout_ms = 5000,
        }, function(err)
          if err then
            vim.notify("Format: " .. err, vim.log.levels.ERROR)
          else
            local msg = "Format: Success"
            if #formatters > 0 then
              msg = msg .. " (" .. table.concat(formatters, ", ") .. ")"
            else
              msg = msg .. " (LSP)"
            end
            vim.api.nvim_echo({{msg, "None"}}, false, {})
          end
        end)
      end,
      desc = "Format buffer",
    },
  },
  opts = {
    formatters_by_ft = {
      python = { "ruff_format" },
      lua = { "stylua" },
      typescript = { "prettier" },
      typescriptreact = { "prettier" },
      javascript = { "prettier" },
      javascriptreact = { "prettier" },
      json = { "prettier" },
    },
    default_format_opts = { quiet = false },
  },
}
