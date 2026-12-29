 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#0e2f20',
    base01 = '#133f2b',
    base02 = '#184e36',
    base03 = '#66766e',
    base04 = '#afb6b3',
    base05 = '#f2f3f2',
    base06 = '#f2f3f2',
    base07 = '#f2f3f2',
    base08 = '#fd4663',
    base09 = '#6293d0',
    base0A = '#5fd65c',
    base0B = '#67e4ac',
    base0C = '#96bbe9',
    base0D = '#93ecc4',
    base0E = '#98e996',
    base0F = '#bff4be',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f2f3f2',          bg = '#0e2f20' })
  hi('TelescopeBorder',         { fg = '#66766e',             bg = '#0e2f20' })
  hi('TelescopePromptNormal',   { fg = '#f2f3f2',          bg = '#0e2f20' })
  hi('TelescopePromptBorder',   { fg = '#66766e',             bg = '#0e2f20' })
  hi('TelescopePromptPrefix',   { fg = '#67e4ac',             bg = '#0e2f20' })
  hi('TelescopePromptCounter',  { fg = '#afb6b3',  bg = '#0e2f20' })
  hi('TelescopePromptTitle',    { fg = '#0e2f20',             bg = '#67e4ac' })
  hi('TelescopePreviewTitle',   { fg = '#0e2f20',             bg = '#5fd65c' })
  hi('TelescopeResultsTitle',   { fg = '#0e2f20',             bg = '#6293d0' })
  hi('TelescopeSelection',      { fg = '#f2f3f2',          bg = '#184e36' })
  hi('TelescopeSelectionCaret', { fg = '#67e4ac',             bg = '#184e36' })
  hi('TelescopeMatching',       { fg = '#67e4ac',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f2f3f2',          bg = '#0e2f20' })
  hi('MiniPickBorder',         { fg = '#66766e',             bg = '#0e2f20' })
  hi('MiniPickPrompt',   { fg = '#f2f3f2',          bg = '#0e2f20' })
  hi('MiniPickPromptPrefix',   { fg = '#67e4ac',             bg = '#0e2f20' })
  hi('MiniPickBorderText',    { fg = '#0e2f20',             bg = '#67e4ac' })
  hi('MiniPickMatchCurrent',      { fg = '#f2f3f2',          bg = '#184e36' })
  hi('MiniPickPromptCaret', { fg = '#67e4ac',             bg = '#184e36' })
  hi('MiniPickMatchRanges',       { fg = '#67e4ac',             bold = true })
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
