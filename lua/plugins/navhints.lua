-- show navigation hints: 5j / 3k in number column,
-- and word-motion hints (w, b, 2w, 3w) after each word on current line
return {
  "nvim-lua/plenary.nvim",
  lazy = true,
  init = function()
    vim.opt.relativenumber = true
    vim.opt.number = true

    -- number column: show "5j" / "3k" instead of plain numbers
    vim.opt.statuscolumn = [[%!v:lua.NavHint()]]

    _G.NavHint = function()
      local line = vim.v.lnum
      local cur = vim.fn.line(".")
      local rel = line - cur
      local label
      if rel == 0 then
        label = tostring(line)
      elseif rel == 1 then
        label = "j"
      elseif rel == -1 then
        label = "k"
      elseif rel > 0 then
        label = rel .. "j"
      else
        label = (-rel) .. "k"
      end
      return "%=" .. label .. " "
    end

    -- ── inline word-motion hints on the current line ──
    local ns = vim.api.nvim_create_namespace("navhints_inline")
    local group = vim.api.nvim_create_augroup("navhints", { clear = true })
    local hl_set = false

    local function update_inline_hints()
      if vim.fn.mode() ~= "n" then return end
      if not vim.api.nvim_buf_get_option(0, "modifiable") then return end
      if not hl_set then
        vim.api.nvim_set_hl(0, "NavHintWord", { fg = "#6b6b6b" })
        hl_set = true
      end

      local buf = vim.api.nvim_get_current_buf()
      vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)

      local cur_line = vim.fn.line(".")
      local cur_col = vim.fn.col(".")
      local line = vim.api.nvim_get_current_line()
      local hl_group = "NavHintWord"

      -- find all word-start positions matching Vim's w/b motion:
      -- runs of keyword chars, or runs of non-keyword non-whitespace chars
      local function is_kw(c)
        return c:match("[a-zA-Z0-9_]")
      end
      local words = {}
      local i = 1
      while i <= #line do
        local c = line:sub(i, i)
        if c ~= " " and c ~= "\t" then
          words[#words + 1] = i
          if is_kw(c) then
            i = i + 1
            while i <= #line and is_kw(line:sub(i, i)) do
              i = i + 1
            end
          else
            i = i + 1
            while i <= #line do
              local nc = line:sub(i, i)
              if nc == " " or nc == "\t" or is_kw(nc) then break end
              i = i + 1
            end
          end
        else
          i = i + 1
        end
      end

      if #words == 0 then return end

      -- find the word under/nearest cursor
      local cursor_word_idx = nil
      for idx, wcol in ipairs(words) do
        if wcol <= cur_col then
          cursor_word_idx = idx
        end
      end
      if cursor_word_idx == nil then
        cursor_word_idx = 0
      end

      -- forward hints: w, 2w, 3w…
      for i = cursor_word_idx + 1, #words do
        local count = i - cursor_word_idx
        local label = count == 1 and "w" or count .. "w"
        vim.api.nvim_buf_set_extmark(buf, ns, cur_line - 1, words[i] - 1, {
          virt_text = { { label, hl_group } },
          virt_text_pos = "inline",
          priority = 1,
        })
      end

      -- backward hints: b, 2b, 3b…
      -- skip current word if cursor is at its start (b would be a no-op)
      local bwd_idx = cursor_word_idx
      if bwd_idx > 0 and cur_col == words[bwd_idx] then
        bwd_idx = bwd_idx - 1
      end
      for i = bwd_idx, 1, -1 do
        local count = bwd_idx - i + 1
        local label = count == 1 and "b" or count .. "b"
        vim.api.nvim_buf_set_extmark(buf, ns, cur_line - 1, words[i] - 1, {
          virt_text = { { label, hl_group } },
          virt_text_pos = "inline",
          priority = 1,
        })
      end
    end

    vim.api.nvim_create_autocmd("CursorMoved", {
      group = group,
      callback = update_inline_hints,
    })
    -- clear on entering insert mode
    vim.api.nvim_create_autocmd("InsertEnter", {
      group = group,
      callback = function()
        vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
      end,
    })
    -- re-render after leaving insert
    vim.api.nvim_create_autocmd("InsertLeave", {
      group = group,
      callback = function()
        vim.schedule(update_inline_hints)
      end,
    })
    -- after text changes (undo/redo in normal mode)
    vim.api.nvim_create_autocmd("TextChanged", {
      group = group,
      callback = update_inline_hints,
    })
    -- clear on text changes in insert mode (shouldn't show anyway, but be safe)
    vim.api.nvim_create_autocmd("TextChangedI", {
      group = group,
      callback = function()
        vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
      end,
    })
    vim.api.nvim_create_autocmd("BufEnter", {
      group = group,
      callback = function()
        vim.schedule(update_inline_hints)
      end,
    })
    vim.schedule(update_inline_hints)
  end,
}
