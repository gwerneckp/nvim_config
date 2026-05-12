-- LSP + autocompletion + formatters + type checking
--
-- Python:          ruff (lint/format) + basedpyright (type checking)
-- Lua:             lua-language-server (diagnostics, completions, hover, rename)
-- Lua formatting:  stylua (via conform.nvim)
--
-- LSP servers resolve from your shell PATH.
-- Activate your venv before launching nvim so Python LSP
-- binaries are found there.  Install once:
--   pip install ruff basedpyright
-- Mason handles lua-language-server and stylua.
-- Run :Mason and :MasonInstall lua-language-server stylua.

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
          wrap = true,
        },
        virtual_text = false,
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = "▎",
            [vim.diagnostic.severity.WARN]  = "▎",
            [vim.diagnostic.severity.INFO]  = "▎",
            [vim.diagnostic.severity.HINT]  = "▎",
          },
        },
        underline = true,
        update_in_insert = false,
        float = { source = true },
      })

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

      -- lua-language-server: diagnostics, completions, hover, rename
      vim.lsp.config.lua = {
        cmd = { "lua-language-server" },
        filetypes = { "lua" },
        root_markers = { ".luarc.json", ".luarc.jsonc", ".luacheckrc", "stylua.toml", "selene.toml", ".git" },
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            workspace = {
              checkThirdParty = false,
              library = vim.api.nvim_get_runtime_file("", true),
            },
            telemetry = { enable = false },
          },
        },
      }
      vim.lsp.enable("lua")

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
        lua = { "stylua" },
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
  },
}
