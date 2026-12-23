-- The repo is named `nvim`, so give the install an explicit name.
vim.pack.add { { src = 'https://github.com/catppuccin/nvim', name = 'catppuccin' } }

-- Colours follow set-theme, read once at startup; a missing file means stock Mocha. See [[Theme-Switching]].
local overrides = {}
local palette_file = vim.fn.expand '~/.config/themes/active/nvim-colors.lua'
if vim.fn.filereadable(palette_file) == 1 then
  local ok, palette = pcall(dofile, palette_file)
  if ok and type(palette) == 'table' then overrides.mocha = palette end
end

require('catppuccin').setup {
  flavour = 'mocha', -- latte, frappe, macchiato, mocha
  transparent_background = true,
  color_overrides = overrides,
}

vim.cmd.colorscheme 'catppuccin'
