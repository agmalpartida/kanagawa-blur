# Kanagawa Blur

Neovim colorscheme with a soft, blurred Kanagawa-inspired palette. Modular, fast, and integration-friendly.

## Install (lazy.nvim)

```lua
{
  "agmalpartida/kanagawa-blur",
  name = "kanagawa-blur",
  priority = 1000,
}
```

## Use

```lua
vim.cmd.colorscheme("kanagawa-blur")
```

## Optional Setup

```lua
require("kanagawa_blur").setup({
  variant = "blur", -- also: "sakura_night_blur", "cute_blur"
  -- See lua/kanagawa_blur/config.lua for all options and integrations
})
```

## Extras

Terminal/editor themes are available under extras/ (alacritty, kitty, iTerm2, Ghostty, etc.).

## License

MIT - see LICENSE.
