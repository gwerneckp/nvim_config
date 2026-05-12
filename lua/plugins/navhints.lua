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

      local cur_line = vim.fn.line(".") - 1
      local lines = vim.api.nvim_buf_get_lines(buf, cur_line, cur_line + 1, false)
      if #lines == 0 then return end
      local text = lines[1] or ""
      local cursor_col = vim.fn.col(".") -- 1-indexed

      local hl_group = "NavHintWord"

      -- parse words (Vim-style: keyword chars run, or single non-kw char)
      local function is_kw(c)
        return c:match("[a-zA-Z0-9_]")
      end
      local words = {}
      local i = 1
      local len = #text
      while i <= len do
        local c = text:sub(i, i)
        if c == " " or c == "\t" then
          i = i + 1
        elseif is_kw(c) then
          local start = i
          i = i + 1
          while i <= len and is_kw(text:sub(i, i)) do i = i + 1 end
          words[#words + 1] = { start = start, finish = i - 1 }
        else
          words[#words + 1] = { start = i, finish = i }
          i = i + 1
        end
      end

      -- find cursor word
      local cursor_word_idx = nil
      for idx, w in ipairs(words) do
        if cursor_col >= w.start and cursor_col <= w.finish then
          cursor_word_idx = idx
          break
        end
      end
      -- if cursor is on whitespace, act as if in the previous word
      if cursor_word_idx == nil then
        cursor_word_idx = 0
        for idx = #words, 1, -1 do
          if words[idx].finish < cursor_col then
            cursor_word_idx = idx
            break
          end
        end
      end

      -- forward hints: (w)word, (2w)word
      for idx = cursor_word_idx + 1, #words do
        local w = words[idx]
        local count = idx - cursor_word_idx
        local label = count == 1 and "(w)" or "(" .. count .. "w)"
        vim.api.nvim_buf_set_extmark(buf, ns, cur_line, w.start - 1, {
          virt_text = { { label, hl_group } },
          virt_text_pos = "inline",
          priority = 1,
        })
      end

      -- backward hints: (b) before previous word, (2b) before the one before, etc.
      -- if cursor is at the very start of a word, skip it (b would be a no-op)
      local bwd_start = cursor_word_idx
      if bwd_start > 0 and cursor_col == words[bwd_start].start then
        bwd_start = bwd_start - 1
      end
      for idx = bwd_start, 1, -1 do
        local w = words[idx]
        local count = bwd_start - idx + 1
        local label = count == 1 and "(b)" or "(" .. count .. "b)"
        vim.api.nvim_buf_set_extmark(buf, ns, cur_line, w.start - 1, {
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
