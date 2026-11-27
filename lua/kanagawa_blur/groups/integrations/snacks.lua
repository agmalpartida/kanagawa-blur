local p = require("kanagawa_blur.palette")

return {
    SnacksIndent = { fg = p.gray3 },
    SnacksIndentScope = { fg = p.gray5 },
    SnacksDashboardHeader = { fg = p.dashboard_header or p.purple },
    SnacksDashboardDesc = { fg = p.fg_muted },
    SnacksDashboardKey = { fg = p.magenta, bold = true },
    SnacksDashboardIcon = { fg = p.fg_muted },
    SnacksDashboardFooter = { fg = p.purple, italic = true },
    SnacksDashboardSpecial = { fg = p.bright_purple, bold = true, italic = true },
}
