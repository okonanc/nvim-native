 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#16140c',
    base02 = '#201e15',
    base03 = '#969180',
    base04 = '#ccc6b5',
    base05 = '#e8e2d4',
    base06 = '#e8e2d4',
    base07 = '#e8e2d4',
    base08 = '#ffb4ab',
    base09 = '#a8d0b5',
    base0A = '#d0c7a2',
    base0B = '#d8c770',
    base0C = '#a8d0b5',
    base0D = '#d8c770',
    base0E = '#d0c7a2',
    base0F = '#ece3bc',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  hi('TelescopeNormal',         { fg = '#e8e2d4',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#969180',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#e8e2d4',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#969180',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#d8c770',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#ccc6b5',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#d8c770' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#d0c7a2' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#a8d0b5' })
  hi('TelescopeSelection',      { fg = '#e8e2d4',          bg = '#201e15' })
  hi('TelescopeSelectionCaret', { fg = '#d8c770',             bg = '#201e15' })
  hi('TelescopeMatching',       { fg = '#d8c770',             bold = true })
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
