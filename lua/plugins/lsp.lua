-- LSP + autocompletion + formatters + type checking
--
-- ruff        linting + formatting (LSP server)
-- basedpyright  completions, hover, go-to-def, rename, type checking
-- conform     formatting on <leader>f (uses ruff format)
-- nvim-cmp    completion popup UI
--
-- ── LSP servers resolve from your shell PATH ─────────────
-- Activate your venv before launching nvim so LSP
-- binaries are found there.  Install once:
--   pip install ruff basedpyright

return {
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    config = true,
  },

  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
    },
    config = function()
      vim.diagnostic.config({
        virtual_lines = {
          only_current_line = false,
        },
        virtual_text = false,
        signs = true,
        underline = true,
        update_in_insert = false,
        float = { source = true },
      })

      -- colourful diagnostic signs in the number column
      vim.fn.sign_define("DiagnosticSignError", { text = "▎", texthl = "DiagnosticSignError", numhl = "ErrorMsg" })
      vim.fn.sign_define("DiagnosticSignWarn", { text = "▎", texthl = "DiagnosticSignWarn", numhl = "WarningMsg" })
      vim.fn.sign_define("DiagnosticSignInfo", { text = "▎", texthl = "DiagnosticSignInfo", numhl = "DiagnosticSignInfo" })
      vim.fn.sign_define("DiagnosticSignHint", { text = "▎", texthl = "DiagnosticSignHint", numhl = "DiagnosticSignHint" })

      -- ruff: linting + formatting
      vim.lsp.config.ruff = {
        cmd = { "ruff", "server" },
        filetypes = { "python" },
        root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", "setup.cfg", ".git" },
      }
      vim.lsp.enable("ruff")

      -- basedpyright: completions, hover, go-to-def, rename, type checking
      vim.lsp.config.basedpyright = {
        cmd = { "basedpyright-langserver", "--stdio" },
        filetypes = { "python" },
        root_markers = { "pyproject.toml", "setup.cfg", "setup.py", ".git" },
        settings = {
          basedpyright = {
            analysis = {
              typeCheckingMode = "strict",
              reportMissingParameterType = true,
              reportMissingReturnType = true,
            },
          },
        },
      }
      vim.lsp.enable("basedpyright")

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", {}),
        callback = function(ev)
          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = desc })
          end
          map("n", "gd", vim.lsp.buf.definition, "Go to definition")
          map("n", "K", vim.lsp.buf.hover, "Hover documentation")
          map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
          map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("n", "gr", vim.lsp.buf.references, "References")
          map("n", "[d", vim.diagnostic.goto_prev, "Previous diagnostic")
          map("n", "]d", vim.diagnostic.goto_next, "Next diagnostic")
          map("n", "<leader>e", function() vim.diagnostic.open_float() end, "Line diagnostics")
        end,
      })
    end,
  },

  {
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
      },
      default_format_opts = { quiet = true },
    },
  },

  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      local cmp = require("cmp")
      cmp.setup({
        sources = { { name = "nvim_lsp" } },
        mapping = cmp.mapping.preset.insert({
          ["<Tab>"] = cmp.mapping.select_next_item(),
          ["<S-Tab>"] = cmp.mapping.select_prev_item(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<C-Space>"] = cmp.mapping.complete(),
        }),
        snippet = { expand = function(_) end },
      })
    end,
  },
}
