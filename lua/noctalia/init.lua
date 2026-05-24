local config = require("noctalia.config")
local palette = require("noctalia.palette")

local M = {}
local uv = vim.uv or vim.loop

local auto_reload = {
  watcher = nil,
  timer = nil,
  path = nil,
  dir = nil,
  file = nil,
}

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

local function close_handle(handle)
  if handle and not handle:is_closing() then
    handle:stop()
    handle:close()
  end
end

local function stop_auto_reload()
  close_handle(auto_reload.watcher)
  close_handle(auto_reload.timer)
  auto_reload.watcher = nil
  auto_reload.timer = nil
  auto_reload.path = nil
  auto_reload.dir = nil
  auto_reload.file = nil
end

local function filename(path)
  return path and path:gsub("\\", "/"):match("([^/]+)$") or nil
end

local function configure_auto_reload()
  if not config.options.auto_reload then
    stop_auto_reload()
    return
  end

  local path = vim.fn.expand(config.options.palette_path or palette.default_path())
  local dir = vim.fn.fnamemodify(path, ":h")
  local file = vim.fn.fnamemodify(path, ":t")

  if auto_reload.path == path and auto_reload.watcher and not auto_reload.watcher:is_closing() then return end

  stop_auto_reload()

  local file_stat = uv.fs_stat(path)
  if not file_stat or file_stat.type ~= "file" then return end

  local dir_stat = uv.fs_stat(dir)
  if not dir_stat or dir_stat.type ~= "directory" then return end

  auto_reload.watcher = uv.new_fs_event()
  auto_reload.timer = uv.new_timer()
  auto_reload.path = path
  auto_reload.dir = dir
  auto_reload.file = file

  local ok = pcall(function()
    auto_reload.watcher:start(dir, {}, function(err, changed)
      if err then return end

      local changed_file = filename(changed)
      if changed_file and changed_file ~= auto_reload.file then return end
      if not auto_reload.timer or auto_reload.timer:is_closing() then return end

      auto_reload.timer:stop()
      auto_reload.timer:start(100, 0, vim.schedule_wrap(function()
        if config.options.auto_reload and vim.g.colors_name == "noctalia" then M.load() end
      end))
    end)
  end)

  if not ok then stop_auto_reload() end
end

function M.setup(opts)
  config.setup(opts)
  configure_auto_reload()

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

  if not M._autocmds_created then
    vim.api.nvim_create_autocmd("VimLeavePre", {
      group = vim.api.nvim_create_augroup("NoctaliaAutoReload", { clear = true }),
      callback = stop_auto_reload,
    })

    M._autocmds_created = true
  end
end

function M.load(opts)
  if opts then
    config.setup(opts)
    configure_auto_reload()
  end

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
