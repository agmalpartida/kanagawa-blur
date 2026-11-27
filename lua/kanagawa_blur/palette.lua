local config = require("kanagawa_blur.config")
local get_palette = require("kanagawa_blur.variant")

local function deep_merge(a, b)
  return vim.tbl_deep_extend("force", {}, a or {}, b or {})
end

return (function()
  local name = config._resolved_palette_name()
  local p = get_palette(name)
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
  p = deep_merge(p, flatten((config.palettes and config.palettes.global) or {}))
  p = deep_merge(p, flatten((config.palettes and config.palettes[name]) or {}))
  p.none = p.none or "NONE"
  p._name = name
  return p
end)()
