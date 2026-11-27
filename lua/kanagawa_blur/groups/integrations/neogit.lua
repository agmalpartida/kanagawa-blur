local palette = require("kanagawa_blur.palette")

local u = require("kanagawa_blur.utils.color_utils")

local DARKEN_AMOUNT = 0.20

return {
    NeogitDiffDeleteHighlight = { bg = u.darken(palette.orange, DARKEN_AMOUNT, palette.bg_dark), fg = palette.orange },
    NeogitDiffDelete = { bg = u.darken(palette.orange, DARKEN_AMOUNT, palette.bg_dark), fg = palette.orange },
    NeogitDiffDeleteCursor = { bg = palette.orange, fg = u.darken(palette.orange, DARKEN_AMOUNT, palette.bg_dark) },

    NeogitDiffAddHighlight = { bg = u.darken(palette.green, DARKEN_AMOUNT, palette.bg_dark), fg = palette.green },
    NeogitDiffAdd = { bg = u.darken(palette.green, DARKEN_AMOUNT, palette.bg_dark), fg = palette.green },
    NeogitDiffAddCursor = { bg = palette.green, fg = u.darken(palette.green, DARKEN_AMOUNT, palette.bg_dark) },

	NeogitDiffContextHighlight = { bg = palette.gray2 },
    NeogitDiffContext = { bg = palette.bg_dark },

	NeogitHunkHeaderHighlight = { bg = palette.gray4, fg = palette.fg },
	NeogitHunkHeader = { bg = palette.gray2, fg = palette.fg },
	NeogitHunkHeaderCursor = { bg = palette.gray4, fg = palette.fg },

	NeogitCommitViewHeader = { bg = u.darken(palette.blue, DARKEN_AMOUNT, palette.bg), fg = palette.blue },
}
