local M = {}

local config = require("kanagawa_blur.config")

-- Load the colorscheme. Optional argument selects a palette for this load.
function M.colorscheme(palette)
  if palette then config.palette = palette end

  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
  vim.o.termguicolors = true
  vim.g.colors_name = "kanagawa-blur"
  require("kanagawa_blur.highlights").setup()
end

M.load = M.colorscheme -- alias like astrotheme
M.setup = require("kanagawa_blur.config").setup

return M
