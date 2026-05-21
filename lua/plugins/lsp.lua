-- LSP configuration: Python (ruff, basedpyright), TypeScript/JS (vtsls), Lua (lua-language-server)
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
          -- Increase indentation to give it more room
          indent = 2,
          prefix = "  ",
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

      -- vtsls: TypeScript/JavaScript completions, hover, go-to-def, rename, refactor, type checking
      vim.lsp.config.vtsls = {
        cmd = { "vtsls", "--stdio" },
        filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact", "json" },
        root_markers = {
          "tsconfig.json", "jsconfig.json", "package.json", ".git",
        },
        settings = {
          typescript = {
            preferences = {
              includeCompletionsForModuleExports = true,
              includeCompletionsWithInsertText = true,
            },
            suggest = { autoImports = true },
            format = { enable = false }, -- let prettier handle formatting
          },
          javascript = {
            format = { enable = false },
          },
        },
      }
      vim.lsp.enable("vtsls")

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

          -- Helper to check if telescope is available
          local has_telescope, telescope = pcall(require, "telescope.builtin")

          map("n", "gd", vim.lsp.buf.definition, "Go to definition")
          map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
          map("n", "K", vim.lsp.buf.hover, "Hover documentation")
          map("n", "gi", has_telescope and telescope.lsp_implementations or vim.lsp.buf.implementation, "Go to implementation")
          map("n", "gt", has_telescope and telescope.lsp_type_definitions or vim.lsp.buf.type_definition, "Go to type definition")
          map("n", "gr", has_telescope and telescope.lsp_references or vim.lsp.buf.references, "References")
          map("n", "gK", vim.lsp.buf.signature_help, "Signature help")
          map("i", "<C-k>", vim.lsp.buf.signature_help, "Signature help")

          map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("n", "<leader>cs", vim.lsp.buf.signature_help, "Signature help")
          map("n", "<leader>cr", has_telescope and telescope.lsp_references or vim.lsp.buf.references, "References")
          map("n", "<leader>co", has_telescope and telescope.lsp_document_symbols or vim.lsp.buf.document_symbol, "Document symbols")

          map("n", "[d", vim.diagnostic.goto_prev, "Previous diagnostic")
          map("n", "]d", vim.diagnostic.goto_next, "Next diagnostic")
        end,
      })
    end,
  },
}
