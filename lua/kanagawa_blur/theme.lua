local config = require("kanagawa_blur.config")
local get_palette = require("kanagawa_blur.variant")

local M = {}

local function deep_merge(a, b)
  return vim.tbl_deep_extend("force", {}, a or {}, b or {})
end

local function resolve_palette()
  local name = config._resolved_palette_name()
  local base = get_palette(name)
  -- apply override layers
  local function flatten(ovr)
    local out = {}
    for k, v in pairs(ovr or {}) do
      if k == "ui" or k == "syntax" then
        for kk, vv in pairs(v or {}) do out[kk] = vv end
      else
        out[k] = v
      end
    end
    return out
  end

  local p = deep_merge(base, flatten((config.palettes and config.palettes.global) or {}))
  p = deep_merge(p, flatten((config.palettes and config.palettes[name]) or {}))
  p.none = p.none or "NONE"
  p._name = name
  return name, p
end

local function collect_highlights(p)
  local function merge(into, from)
    for k, v in pairs(from or {}) do into[k] = v end
  end

  local hl = {}
  merge(hl, require("kanagawa_blur.groups.editor"))
  merge(hl, require("kanagawa_blur.groups.syntax"))

  for integration, enabled in pairs(config.integrations or {}) do
    if enabled then
      local ok, mod = pcall(require, "kanagawa_blur.groups.integrations." .. integration)
      if ok and type(mod) == "table" then merge(hl, mod) end
    end
  end

  return hl
end

local function apply_style_toggles(hl, p)
  local style = config.style or {}

  if style.transparent then
    local make_transparent = {
      "Normal", "NormalNC", "NormalFloat", "SignColumn", "FoldColumn",
      "Winbar", "WinbarNC", "StatusLine", "StatusLineNC",
      "TabLine", "TabLineFill", "Pmenu", "PmenuSbar", "PmenuThumb",
    }
    for _, g in ipairs(make_transparent) do
      hl[g] = vim.tbl_extend("force", hl[g] or {}, { bg = "NONE" })
    end
  end

  if style.inactive then
    hl.NormalNC = vim.tbl_extend("force", hl.NormalNC or {}, { fg = p.fg_muted })
    hl.StatusLineNC = vim.tbl_extend("force", hl.StatusLineNC or {}, { fg = p.fg_muted })
    hl.WinbarNC = vim.tbl_extend("force", hl.WinbarNC or {}, { fg = p.fg_muted })
  end

  if style.float == false then
    hl.NormalFloat = vim.tbl_extend("force", hl.NormalFloat or {}, { bg = p.bg_dark })
    hl.FloatBorder = vim.tbl_extend("force", hl.FloatBorder or {}, { bg = p.bg_dark })
  end

  if style.neotree == false then
    -- If present, align neo-tree backgrounds with main background
    for _, g in ipairs({ "NeoTreeNormal", "NeoTreeNormalNC" }) do
      if hl[g] then hl[g].bg = p.bg_dark end
    end
  end
end

local function apply_overrides(hl, p, palette_name)
  local overrides = config.highlights or {}

  local function apply_layer(layer)
    if not layer then return end
    if type(layer.modify_hl_groups) == "function" then layer.modify_hl_groups(hl, p) end
    for k, v in pairs(layer) do
      if k ~= "modify_hl_groups" then
        hl[k] = vim.tbl_extend("force", hl[k] or {}, v)
      end
    end
  end

  apply_layer(overrides.global)
  apply_layer(overrides[palette_name])
end

function M.build()
  local name, p = resolve_palette()
  local hl = collect_highlights(p)
  apply_style_toggles(hl, p)
  apply_overrides(hl, p, name)
  -- legacy last-minute overrides
  for k, v in pairs(config.highlight_overrides or {}) do
    hl[k] = vim.tbl_extend("force", hl[k] or {}, v)
  end
  return name, p, hl
end

function M.apply()
  local _, _, hl = M.build()
  for group, settings in pairs(hl) do
    vim.api.nvim_set_hl(0, group, settings)
  end
end

return M
