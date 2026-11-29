 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#1b110c',
    base01 = '#281d18',
    base02 = '#332822',
    base03 = '#a48c7f',
    base04 = '#ddc1b3',
    base05 = '#f2dfd6',
    base06 = '#f2dfd6',
    base07 = '#f2dfd6',
    base08 = '#ffb4ab',
    base09 = '#cccc51',
    base0A = '#fab895',
    base0B = '#ffb68e',
    base0C = '#cccc51',
    base0D = '#ffb68e',
    base0E = '#fab895',
    base0F = '#ffdbca',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f2dfd6',          bg = '#1b110c' })
  hi('TelescopeBorder',         { fg = '#a48c7f',             bg = '#1b110c' })
  hi('TelescopePromptNormal',   { fg = '#f2dfd6',          bg = '#1b110c' })
  hi('TelescopePromptBorder',   { fg = '#a48c7f',             bg = '#1b110c' })
  hi('TelescopePromptPrefix',   { fg = '#ffb68e',             bg = '#1b110c' })
  hi('TelescopePromptCounter',  { fg = '#ddc1b3',  bg = '#1b110c' })
  hi('TelescopePromptTitle',    { fg = '#1b110c',             bg = '#ffb68e' })
  hi('TelescopePreviewTitle',   { fg = '#1b110c',             bg = '#fab895' })
  hi('TelescopeResultsTitle',   { fg = '#1b110c',             bg = '#cccc51' })
  hi('TelescopeSelection',      { fg = '#f2dfd6',          bg = '#332822' })
  hi('TelescopeSelectionCaret', { fg = '#ffb68e',             bg = '#332822' })
  hi('TelescopeMatching',       { fg = '#ffb68e',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f2dfd6',          bg = '#1b110c' })
  hi('MiniPickBorder',         { fg = '#a48c7f',             bg = '#1b110c' })
  hi('MiniPickPrompt',   { fg = '#f2dfd6',          bg = '#1b110c' })
  hi('MiniPickPromptPrefix',   { fg = '#ffb68e',             bg = '#1b110c' })
  hi('MiniPickBorderText',    { fg = '#1b110c',             bg = '#ffb68e' })
  hi('MiniPickMatchCurrent',      { fg = '#f2dfd6',          bg = '#332822' })
  hi('MiniPickPromptCaret', { fg = '#ffb68e',             bg = '#332822' })
  hi('MiniPickMatchRanges',       { fg = '#ffb68e',             bold = true })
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
