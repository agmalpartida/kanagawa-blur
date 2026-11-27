local config = {}

-- AstroTheme-style configuration surface
local default_config = {
  terminal_colors = true,

  -- Palette selection
  palette = "blur", -- default palette when calling :colorscheme kanagawa-blur
  background = {      -- select palette by :h 'background'
    light = "cute_blur",
    dark = "blur",
  },

  -- Styling toggles similar to astrotheme.style
  style = {
    transparent = false, -- make main backgrounds transparent
    inactive = true,     -- dim inactive windows
    float = true,        -- use a separate float background
    neotree = true,      -- style neo-tree background
  },

  -- Fine-grained editor styles
  styles = {
    comments = {},
    keywords = {},
    identifiers = {},
    functions = {},
    variables = {},
    booleans = {},
  },

  -- Plugin integrations (kept for backwards-compat)
  integrations = {
    alpha = true,
    blink = true,
    cmp = true,
    flash = true,
    gitsigns = true,
    hop = true,
    indent_blankline = true,
    lazy = true,
    lsp = true,
    markdown = true,
    mason = true,
    mini = true,
    navic = true,
    neo_tree = true,
    neogit = true,
    neorg = true,
    noice = true,
    notify = true,
    rainbow_delimiters = true,
    render_markdown = true,
    snacks = true,
    telescope = true,
    treesitter = true,
    illuminate = true,
  },

  -- AstroTheme-style override layers
  palettes = {
    global = {},         -- override any palette key across all palettes
    -- blur = { ui = { accent = "#CC83E3" }, syntax = { comment = "#888888" } },
  },

  highlights = {
    -- global = { modify_hl_groups = function(hl, c) end, Group = { fg = "#fff" } },
  },

  highlight_overrides = {}, -- legacy manual overrides (applied last)
}

function config.setup(opts)
  if not opts then return end
  for k, v in pairs(opts) do
    if k == "integrations" then
      for integration, enabled in pairs(v) do
        default_config.integrations[integration] = enabled
      end
    elseif k == "styles" then
      for style_key, style_value in pairs(v) do
        if default_config.styles[style_key] ~= nil then
          config.styles[style_key] = vim.tbl_deep_extend("force", default_config.styles[style_key], style_value)
        end
      end
    elseif k == "style" or k == "palettes" or k == "highlights" then
      default_config[k] = vim.tbl_deep_extend("force", default_config[k] or {}, v)
    else
      config[k] = v
    end
  end
end

-- tiny helpers exposed for internal use
function config._resolved_palette_name()
  local pal = config.palette or default_config.palette
  if pal and pal ~= "auto" then return pal end
  local bg = vim.o.background == "light" and "light" or "dark"
  local map = config.background or default_config.background or {}
  return map[bg] or (default_config.palette or "blur")
end

return setmetatable(config, { __index = default_config })
