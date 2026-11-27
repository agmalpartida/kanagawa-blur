# Kanagawa Blur

Neovim colorscheme with a soft, blurred Kanagawa-inspired palette. Now with an AstroTheme-like API (palettes, background mapping, style toggles, and override layers).

## Install (lazy.nvim)
Use the mode branch to try the new AstroTheme-like API:

```lua
{
  "agmalpartida/kanagawa-blur",
  branch = "agalvez/mode", -- AstroTheme-style mode
  name = "kanagawa-blur",
  priority = 1000,
  opts = {
    palette = "blur",                 -- default palette for :colorscheme kanagawa-blur
    background = { light = "cute_blur", dark = "blur" },
    style = { transparent = false, inactive = true, float = true, neotree = true },
    -- palette overrides (global and per-palette)
    palettes = {
      global = { accent = "#CC83E3" },
      blur = { comment = "#8BA7C1" },
    },
    -- highlight overrides (global and per-palette)
    highlights = {
      global = {
        modify_hl_groups = function(hl, c)
          hl.PluginColor4 = { fg = c.accent, bg = c.none }
        end,
        ["@string"] = { fg = "#ffb4e6" },
      },
      blur = {
        modify_hl_groups = function(hl, _)
          hl.Comment.italic = true
        end,
      },
    },
  },
  config = function(_, opts)
    require("kanagawa_blur").setup(opts)
    vim.cmd.colorscheme("kanagawa-blur")
  end,
}
```

## Use

```lua
vim.cmd.colorscheme("kanagawa-blur")
```

## Optional Setup (AstroTheme-style)

```lua
require("kanagawa_blur").setup({
  palette = "blur",                 -- default palette for :colorscheme kanagawa-blur
  background = { light = "cute_blur", dark = "blur" },
  style = { transparent = false, inactive = true, float = true, neotree = true },
  -- palette overrides (global and per-palette)
  palettes = {
    global = { accent = "#CC83E3" },
    blur = { comment = "#8BA7C1" },
  },
  -- highlight overrides (global and per-palette)
  highlights = {
    global = {
      modify_hl_groups = function(hl, c)
        hl.PluginColor4 = { fg = c.accent, bg = c.none }
      end,
      ["@string"] = { fg = "#ffb4e6" },
    },
    blur = {
      modify_hl_groups = function(hl, _)
        hl.Comment.italic = true
      end,
    },
  },
})
```

## Extras

Terminal/editor themes are available under extras/ (alacritty, kitty, iTerm2, Ghostty, etc.).

Tips:
- Call require("kanagawa_blur").load("cute_blur") to switch palette at runtime.
- Set vim.o.background to pick from background.light/dark when palette = "auto".

## License

MIT - see LICENSE.
