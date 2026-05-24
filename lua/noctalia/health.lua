local M = {}

local function health()
  local h = vim.health
  return {
    start = h.start or h.report_start,
    ok = h.ok or h.report_ok,
    warn = h.warn or h.report_warn,
    info = h.info or h.report_info,
  }
end

function M.check()
  local h = health()
  h.start("noctalia.nvim")

  local config = require("noctalia.config").options
  local palette = require("noctalia.palette")
  local path = vim.fn.expand(config.palette_path or palette.default_path())
  local p = palette.get(config)

  if (vim.uv or vim.loop).fs_stat(path) then
    h.ok(("Found Noctalia palette: %s"):format(path))
  else
    h.warn(("Noctalia palette not found at %s; using bundled fallback colors"):format(path))
  end

  if p.source_error then h.warn(p.source_error) end
  h.info(("Active palette source: %s"):format(p.source))
end

return M
