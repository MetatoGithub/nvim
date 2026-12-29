 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#291426',
    base01 = '#371b33',
    base02 = '#452140',
    base03 = '#71626f',
    base04 = '#b6afb5',
    base05 = '#f3f2f3',
    base06 = '#f3f2f3',
    base07 = '#f3f2f3',
    base08 = '#fd4663',
    base09 = '#d66d5c',
    base0A = '#d65c87',
    base0B = '#e467d2',
    base0C = '#e9a196',
    base0D = '#ec93df',
    base0E = '#e996b3',
    base0F = '#f4bed1',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f3f2f3',          bg = '#291426' })
  hi('TelescopeBorder',         { fg = '#71626f',             bg = '#291426' })
  hi('TelescopePromptNormal',   { fg = '#f3f2f3',          bg = '#291426' })
  hi('TelescopePromptBorder',   { fg = '#71626f',             bg = '#291426' })
  hi('TelescopePromptPrefix',   { fg = '#e467d2',             bg = '#291426' })
  hi('TelescopePromptCounter',  { fg = '#b6afb5',  bg = '#291426' })
  hi('TelescopePromptTitle',    { fg = '#291426',             bg = '#e467d2' })
  hi('TelescopePreviewTitle',   { fg = '#291426',             bg = '#d65c87' })
  hi('TelescopeResultsTitle',   { fg = '#291426',             bg = '#d66d5c' })
  hi('TelescopeSelection',      { fg = '#f3f2f3',          bg = '#452140' })
  hi('TelescopeSelectionCaret', { fg = '#e467d2',             bg = '#452140' })
  hi('TelescopeMatching',       { fg = '#e467d2',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f3f2f3',          bg = '#291426' })
  hi('MiniPickBorder',         { fg = '#71626f',             bg = '#291426' })
  hi('MiniPickPrompt',   { fg = '#f3f2f3',          bg = '#291426' })
  hi('MiniPickPromptPrefix',   { fg = '#e467d2',             bg = '#291426' })
  hi('MiniPickBorderText',    { fg = '#291426',             bg = '#e467d2' })
  hi('MiniPickMatchCurrent',      { fg = '#f3f2f3',          bg = '#452140' })
  hi('MiniPickPromptCaret', { fg = '#e467d2',             bg = '#452140' })
  hi('MiniPickMatchRanges',       { fg = '#e467d2',             bold = true })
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
