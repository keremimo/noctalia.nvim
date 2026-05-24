local config = require("noctalia.config").options
local p = require("noctalia.palette").get(config)

local function section(fg, bg, gui)
  return { fg = fg, bg = bg, gui = gui }
end

return {
  normal = {
    a = section(p.on_primary, p.primary, "bold"),
    b = section(p.fg, p.bg_highlight),
    c = section(p.fg_dim, p.bg_dark),
  },
  insert = {
    a = section(p.on_secondary, p.secondary, "bold"),
    b = section(p.fg, p.bg_highlight),
    c = section(p.fg_dim, p.bg_dark),
  },
  visual = {
    a = section(p.on_tertiary, p.tertiary, "bold"),
    b = section(p.fg, p.bg_highlight),
    c = section(p.fg_dim, p.bg_dark),
  },
  replace = {
    a = section(p.on_error, p.error, "bold"),
    b = section(p.fg, p.bg_highlight),
    c = section(p.fg_dim, p.bg_dark),
  },
  command = {
    a = section(p.on_primary, p.primary_light, "bold"),
    b = section(p.fg, p.bg_highlight),
    c = section(p.fg_dim, p.bg_dark),
  },
  inactive = {
    a = section(p.fg_muted, p.bg_alt, "bold"),
    b = section(p.fg_muted, p.bg_alt),
    c = section(p.fg_muted, p.bg_dark),
  },
}
