-- toggle AI autocompletion (minuet-ai) on/off
--
-- Provides:
--   :AIToggle          — toggle virtual text autocompletion in current buffer
--   :AIEnable          — enable it
--   :AIDisable         — disable it
--   vim.g.ai_enabled   — reflects the state of the current buffer (read-only)

local function current_state()
  return vim.b.minuet_virtual_text_auto_trigger ~= false
end

function _G.__ai_toggle()
  vim.cmd("Minuet virtualtext toggle")
end

function _G.__ai_enable()
  vim.b.minuet_virtual_text_auto_trigger = true
end

function _G.__ai_disable()
  vim.b.minuet_virtual_text_auto_trigger = false
end

-- keep vim.g.ai_enabled in sync so statusline / which-key can read it
vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter", "OptionSet" }, {
  group = vim.api.nvim_create_augroup("AIToggleSync", { clear = true }),
  callback = function()
    vim.g.ai_enabled = current_state()
  end,
})

vim.api.nvim_create_user_command("AIToggle",  function() _G.__ai_toggle()  end, { desc = "Toggle AI autocompletion" })
vim.api.nvim_create_user_command("AIEnable",  function() _G.__ai_enable()  end, { desc = "Enable AI autocompletion" })
vim.api.nvim_create_user_command("AIDisable", function() _G.__ai_disable() end, { desc = "Disable AI autocompletion" })
