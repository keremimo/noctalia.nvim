local config = require("noctalia.config")
local palette = require("noctalia.palette")

local M = {}

local function set_terminal_colors(p)
  local t = p.terminal
  vim.g.terminal_color_0 = t.black
  vim.g.terminal_color_1 = t.red
  vim.g.terminal_color_2 = t.green
  vim.g.terminal_color_3 = t.yellow
  vim.g.terminal_color_4 = t.blue
  vim.g.terminal_color_5 = t.magenta
  vim.g.terminal_color_6 = t.cyan
  vim.g.terminal_color_7 = t.white
  vim.g.terminal_color_8 = t.bright_black
  vim.g.terminal_color_9 = t.bright_red
  vim.g.terminal_color_10 = t.bright_green
  vim.g.terminal_color_11 = t.bright_yellow
  vim.g.terminal_color_12 = t.bright_blue
  vim.g.terminal_color_13 = t.bright_magenta
  vim.g.terminal_color_14 = t.bright_cyan
  vim.g.terminal_color_15 = t.bright_white
end

function M.setup(opts)
  config.setup(opts)

  if not M._commands_created then
    vim.api.nvim_create_user_command("NoctaliaReload", function()
      M.load()
    end, { desc = "Reload the Noctalia colorscheme from the Noctalia palette file" })

    vim.api.nvim_create_user_command("NoctaliaPalette", function()
      local p = palette.get(config.options)
      local message = ("Noctalia palette source: %s (%s)"):format(p.source_path or "fallback", p.source)
      if p.source_error then message = message .. "; " .. p.source_error end
      print(message)
    end, { desc = "Print the active Noctalia palette source" })

    M._commands_created = true
  end
end

function M.load(opts)
  if opts then config.setup(opts) end

  vim.o.background = "dark"
  vim.o.termguicolors = true

  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end

  vim.g.colors_name = "noctalia"

  local p = palette.get(config.options)
  require("noctalia.highlights").apply(p, config.options)

  if config.options.terminal_colors then set_terminal_colors(p) end
end

function M.palette(opts)
  return palette.get(vim.tbl_deep_extend("force", vim.deepcopy(config.options), opts or {}))
end

return M
