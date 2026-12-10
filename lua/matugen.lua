 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#131319',
    base02 = '#1d1e23',
    base03 = '#90909a',
    base04 = '#c6c5d0',
    base05 = '#e3e1e9',
    base06 = '#e3e1e9',
    base07 = '#e3e1e9',
    base08 = '#ffb4ab',
    base09 = '#e5bad8',
    base0A = '#c3c5dd',
    base0B = '#b9c3ff',
    base0C = '#e5bad8',
    base0D = '#b9c3ff',
    base0E = '#c3c5dd',
    base0F = '#dfe1f9',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e3e1e9',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#90909a',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#e3e1e9',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#90909a',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#b9c3ff',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#c6c5d0',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#b9c3ff' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#c3c5dd' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#e5bad8' })
  hi('TelescopeSelection',      { fg = '#e3e1e9',          bg = '#1d1e23' })
  hi('TelescopeSelectionCaret', { fg = '#b9c3ff',             bg = '#1d1e23' })
  hi('TelescopeMatching',       { fg = '#b9c3ff',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e3e1e9',          bg = '#000000' })
  hi('MiniPickBorder',         { fg = '#90909a',             bg = '#000000' })
  hi('MiniPickPrompt',   { fg = '#e3e1e9',          bg = '#000000' })
  hi('MiniPickPromptPrefix',   { fg = '#b9c3ff',             bg = '#000000' })
  hi('MiniPickBorderText',    { fg = '#000000',             bg = '#b9c3ff' })
  hi('MiniPickMatchCurrent',      { fg = '#e3e1e9',          bg = '#1d1e23' })
  hi('MiniPickPromptCaret', { fg = '#b9c3ff',             bg = '#1d1e23' })
  hi('MiniPickMatchRanges',       { fg = '#b9c3ff',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
