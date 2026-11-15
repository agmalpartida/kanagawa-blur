local config = require("kanagawa_blur.config")
local variant = config.variant or "blur"
local p = require("kanagawa_blur.variant")(variant)

return {
	normal = {
		a = { fg = p.blue, bg = p.surface2, gui = "bold" },
		b = { fg = p.fg, bg = p.gray2 },
		c = { fg = p.fg, bg = p.bg_dark },
	},
	command = { a = { fg = p.accent,  bg = p.surface2, gui = "bold" } },
	insert  = { a = { fg = p.green,   bg = p.surface2, gui = "bold" } },
	visual  = { a = { fg = p.magenta, bg = p.surface2, gui = "bold" } },
	terminal= { a = { fg = p.cyan,    bg = p.surface2, gui = "bold" } },
	replace = { a = { fg = p.orange,  bg = p.surface2, gui = "bold" } },
	inactive = {
		a = { fg = p.gray4, bg = p.bg_dark, gui = "bold" },
		b = { fg = p.gray4, bg = p.bg_dark },
		c = { fg = p.gray4, bg = p.bg_dark },
	},
}
