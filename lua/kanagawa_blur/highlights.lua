local config = require("kanagawa_blur.config")
local theme = require("kanagawa_blur.theme")
local terminal = require("kanagawa_blur.terminal")

local M = {}

function M.setup()
  theme.apply()
  if config.terminal_colors then terminal.setup() end
end

return M
