-- LSP configuration: ruff, basedpyright, and lua-language-server
return {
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

      -- Toggle diagnostics mapping
      vim.keymap.set("n", "<leader>e", function()
        local current = vim.diagnostic.config().virtual_lines
        if current then
          vim.diagnostic.config({ virtual_lines = false })
        else
          vim.diagnostic.config({ virtual_lines = { only_current_line = false, wrap = true } })
        end
      end, { desc = "Toggle diagnostics" })

      -- Set diagnostic highlights (with fallbacks for Apple Terminal)
      vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", { sp = "#f38ba8", undercurl = true, underline = true, bold = true })
      vim.api.nvim_set_hl(0, "DiagnosticUnderlineWarn",  { sp = "#f9e2af", undercurl = true, underline = true, bold = true })
      vim.api.nvim_set_hl(0, "DiagnosticUnderlineInfo",  { sp = "#89b4fa", undercurl = true, underline = true, bold = true })
      vim.api.nvim_set_hl(0, "DiagnosticUnderlineHint",  { sp = "#a6e3a1", undercurl = true, underline = true, bold = true })

      -- diagnostic virtual lines: subtle separator from real code
      vim.api.nvim_set_hl(0, "DiagnosticVirtualLineWarn", { fg = "#f9e2af", italic = true })
      vim.api.nvim_set_hl(0, "DiagnosticVirtualLineError", { fg = "#f38ba8", italic = true })
      vim.api.nvim_set_hl(0, "DiagnosticVirtualLineInfo", { fg = "#89b4fa", italic = true })
      vim.api.nvim_set_hl(0, "DiagnosticVirtualLineHint", { fg = "#a6e3a1", italic = true })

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
        end,
      })
    end,
  },
}
