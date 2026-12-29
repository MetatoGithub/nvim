return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    local configs = require("nvim-treesitter")
    require('nvim-treesitter').install { 'rust', 'javascript', 'css', 'html', 'php', 'lua', 'c' }
    configs.setup({
      highlight = {
	enable = true
      },
      indent = {
	enable = true
      },
      autotag = {
	enable = true
      },
    })
  end
}
