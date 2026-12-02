local M = {}

local enabled_comment_highlights = false
local comment_groups = { "@comment", "@lsp.type.comment", "@lsp.type.comment.doc" }
local highlight_colorscheme = { fg = "#fd971f", bold = true, italic = false }
local highlight_color = tonumber("fd971f", 16)
local saved_colorscheme = {}

local function apply()
  for _, group in ipairs(comment_groups) do
    local hl = vim.api.nvim_get_hl(0, { name = group, link = true })
    -- Save the current style if its not highlighted
    if hl.link or hl.fg ~= highlight_color then
      saved_colorscheme[group] = hl
    end
    vim.api.nvim_set_hl(0, group, highlight_colorscheme)
  end
end

local function restore()
  for _, group in ipairs(comment_groups) do
    vim.api.nvim_set_hl(0, group, saved_colorscheme[group] or {})
  end
  saved_colorscheme = {}
end

function M.toggle()
  enabled_comment_highlights = not enabled_comment_highlights
  if enabled_comment_highlights then
    apply()
    Snacks.notifier.notify("Comment highlights: ON", "info")
  else
    restore()
    Snacks.notifier.notify("Comment highlights: OFF", "info")
  end
end

function M.setup()
  -- A ColorScheme change resets highlights, so re-snapshot and reapply while ON
  vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("CommentHighlightToggle", { clear = true }),
    callback = function()
      if enabled_comment_highlights then
        apply()
      end
    end,
  })

  if enabled_comment_highlights then
    apply()
  end

  vim.keymap.set("n", "<leader>ux", M.toggle, { desc = "Toggle comment highlights" })
end

return M
