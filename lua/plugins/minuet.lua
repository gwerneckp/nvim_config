-- minuet-ai.nvim: AI-powered code completion via DeepSeek chat API
--
-- Shows "⟐ AI…" in the statusline while a request is in-flight.
--
-- Keybindings (virtual text mode – when cmp menu is closed):
--   <A-A>       Accept full completion
--   <A-a>       Accept one line
--   <A-z> N EN  Accept N lines
--   <A-]>       Next completion candidate
--   <A-[>       Previous completion candidate
--   <A-e>       Dismiss suggestion
return {
  {
    "milanglacier/minuet-ai.nvim",
    version = false, -- always use latest
    config = function()
      local api_key_fn = function()
        return "sk-75c945f544274af288177a807dc66373"
      end

      require("minuet").setup({
        provider = "openai_compatible",
        context_window = 1024,
        throttle = 3000,
        debounce = 1200,
        request_timeout = 15,
        n_completions = 1,
        notify = "warn",
        enable_predicates = {},

        virtualtext = {
          auto_trigger_ft = {
            "python",
            "lua",
            "javascript",
            "typescript",
            "go",
            "rust",
            "java",
            "c",
            "cpp",
            "ruby",
            "bash",
            "zsh",
            "vim",
            "yaml",
            "json",
            "markdown",
          },
          keymap = {
            accept = "<A-A>",
            accept_line = "<A-a>",
            accept_n_lines = "<A-z>",
            next = "<A-]>",
            prev = "<A-[>",
            dismiss = "<A-e>",
          },
        },

        provider_options = {
          openai_compatible = {
            api_key = api_key_fn,
            name = "DeepSeek",
            model = "deepseek-chat",
            stream = true,
            end_point = "https://api.deepseek.com/chat/completions",
            optional = {
              max_tokens = 128,
              top_p = 0.9,
            },
          },
        },
      })
    end,
  },
}
