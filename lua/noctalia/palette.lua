local M = {}

local uv = vim.uv or vim.loop
local sep = package.config:sub(1, 1)

M.fallback_tokens = {
  mPrimary = "#b567e4",
  mOnPrimary = "#201825",
  mSecondary = "#d65cc8",
  mOnSecondary = "#201825",
  mTertiary = "#d2608b",
  mOnTertiary = "#201825",
  mError = "#fd4663",
  mOnError = "#201825",
  mSurface = "#230e30",
  mOnSurface = "#f2f2f3",
  mSurfaceVariant = "#3a174f",
  mOnSurfaceVariant = "#b3afb6",
  mOutline = "#6c6074",
  mShadow = "#230e30",
  mHover = "#d2608b",
  mOnHover = "#201825",
}

local function join(...)
  return table.concat({ ... }, sep)
end

local function is_hex(value)
  return type(value) == "string" and value:match("^#%x%x%x%x%x%x$") ~= nil
end

local function normalize_hex(value)
  return is_hex(value) and value:lower() or nil
end

local function hex_to_rgb(hex)
  hex = normalize_hex(hex)
  if not hex then return nil end

  return {
    r = tonumber(hex:sub(2, 3), 16),
    g = tonumber(hex:sub(4, 5), 16),
    b = tonumber(hex:sub(6, 7), 16),
  }
end

local function rgb_to_hex(rgb)
  return string.format("#%02x%02x%02x", rgb.r, rgb.g, rgb.b)
end

local function channel(value)
  return math.max(0, math.min(255, math.floor(value + 0.5)))
end

function M.blend(foreground, background, alpha)
  local fg = hex_to_rgb(foreground)
  local bg = hex_to_rgb(background)
  if not fg or not bg then return foreground end

  alpha = math.max(0, math.min(1, alpha))

  return rgb_to_hex {
    r = channel((alpha * fg.r) + ((1 - alpha) * bg.r)),
    g = channel((alpha * fg.g) + ((1 - alpha) * bg.g)),
    b = channel((alpha * fg.b) + ((1 - alpha) * bg.b)),
  }
end

function M.mix(color, with, amount)
  return M.blend(with, color, amount)
end

function M.lighten(color, amount)
  return M.mix(color, "#ffffff", amount)
end

function M.darken(color, amount)
  return M.mix(color, "#000000", amount)
end

function M.default_path()
  local xdg_config = vim.env.XDG_CONFIG_HOME
  if not xdg_config or xdg_config == "" then
    xdg_config = join(vim.env.HOME or vim.fn.expand("~"), ".config")
  end

  return join(xdg_config, "noctalia", "colors.json")
end

function M.read_tokens(path)
  local expanded = vim.fn.expand(path or M.default_path())
  if not uv.fs_stat(expanded) then return nil, expanded, nil end

  local ok, lines = pcall(vim.fn.readfile, expanded)
  if not ok then return nil, expanded, "Unable to read Noctalia palette file" end

  local ok_decode, decoded = pcall(vim.json.decode, table.concat(lines, "\n"))
  if not ok_decode or type(decoded) ~= "table" then
    return nil, expanded, "Unable to decode Noctalia palette JSON"
  end

  return decoded, expanded, nil
end

local function normalize_tokens(tokens)
  local normalized = {}
  for key, fallback in pairs(M.fallback_tokens) do
    normalized[key] = normalize_hex(tokens and tokens[key]) or fallback
  end
  return normalized
end

function M.from_tokens(tokens, source_path, source_error)
  local t = normalize_tokens(tokens)

  local p = {
    none = "NONE",
    source = tokens and "noctalia" or "fallback",
    source_path = source_path,
    source_error = source_error,
    tokens = t,

    bg = t.mSurface,
    bg_dark = M.darken(t.mSurface, 0.22),
    bg_darker = M.darken(t.mSurface, 0.35),
    bg_alt = M.mix(t.mSurface, t.mSurfaceVariant, 0.35),
    bg_highlight = M.mix(t.mSurface, t.mSurfaceVariant, 0.65),
    bg_float = t.mSurfaceVariant,

    fg = t.mOnSurface,
    fg_dim = t.mOnSurfaceVariant,
    fg_muted = M.mix(t.mOnSurfaceVariant, t.mOutline, 0.45),

    border = t.mOutline,
    shadow = t.mShadow,

    primary = t.mPrimary,
    on_primary = t.mOnPrimary,
    primary_light = M.lighten(t.mPrimary, 0.3),
    primary_dark = M.darken(t.mPrimary, 0.38),

    secondary = t.mSecondary,
    on_secondary = t.mOnSecondary,
    secondary_light = M.lighten(t.mSecondary, 0.28),
    secondary_dark = M.darken(t.mSecondary, 0.35),

    tertiary = t.mTertiary,
    on_tertiary = t.mOnTertiary,
    tertiary_light = M.lighten(t.mTertiary, 0.28),
    tertiary_dark = M.darken(t.mTertiary, 0.35),

    error = t.mError,
    on_error = t.mOnError,
    error_light = M.lighten(t.mError, 0.3),
    error_dark = M.darken(t.mError, 0.35),

    hover = t.mHover,
    on_hover = t.mOnHover,
  }

  p.cursor_line = p.bg_alt
  p.visual = M.mix(p.bg, p.primary, 0.35)
  p.selection = M.mix(p.bg, p.hover, 0.42)
  p.search = M.mix(p.bg, p.secondary, 0.45)
  p.match = M.mix(p.bg, p.tertiary, 0.45)

  p.diff_add = M.mix(p.bg, p.secondary, 0.22)
  p.diff_change = M.mix(p.bg, p.primary, 0.2)
  p.diff_delete = M.mix(p.bg, p.error, 0.24)
  p.diff_text = M.mix(p.bg, p.tertiary, 0.35)

  p.syntax = {
    comment = p.fg_dim,
    variable = p.fg,
    constant = p.tertiary,
    string = p.secondary,
    escape = p.secondary_light,
    number = p.tertiary_light,
    boolean = p.tertiary,
    func = p.primary,
    keyword = p.primary_light,
    operator = p.fg_dim,
    type = p.secondary_light,
    property = p.fg,
    punctuation = p.fg_dim,
    tag = p.primary_light,
  }

  p.terminal = {
    black = M.mix(p.bg, p.bg_float, 0.45),
    red = p.error,
    green = p.primary,
    yellow = p.secondary,
    blue = p.tertiary,
    magenta = p.primary_light,
    cyan = p.secondary_light,
    white = p.fg,
    bright_black = p.fg_dim,
    bright_red = p.error,
    bright_green = p.primary,
    bright_yellow = p.secondary,
    bright_blue = p.tertiary,
    bright_magenta = p.primary_light,
    bright_cyan = p.secondary_light,
    bright_white = p.fg,
  }

  return p
end

function M.get(opts)
  opts = opts or {}
  local tokens, path, err = M.read_tokens(opts.palette_path)
  return M.from_tokens(tokens, path, err)
end

return M
