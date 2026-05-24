local M = {}
local palette = require("noctalia.palette")

local function merge(spec, style)
  return vim.tbl_extend("force", spec, style or {})
end

local function bg(color, opts)
  return opts.transparent and "NONE" or color
end

local function add_treesitter(h, p, opts)
  h["@annotation"] = { fg = p.primary_light }
  h["@attribute"] = { fg = p.primary_light }
  h["@boolean"] = { fg = p.syntax.boolean }
  h["@character"] = { fg = p.syntax.string }
  h["@character.special"] = { fg = p.syntax.escape }
  h["@comment"] = merge({ fg = p.syntax.comment }, opts.styles.comments)
  h["@constant"] = { fg = p.syntax.constant }
  h["@constant.builtin"] = { fg = p.primary_light }
  h["@constant.macro"] = { fg = p.tertiary_light }
  h["@constructor"] = { fg = p.primary_light }
  h["@diff.delta"] = { fg = p.primary }
  h["@diff.minus"] = { fg = p.error }
  h["@diff.plus"] = { fg = p.secondary }
  h["@function"] = merge({ fg = p.syntax.func }, opts.styles.functions)
  h["@function.builtin"] = { fg = p.primary_light }
  h["@function.call"] = { fg = p.syntax.func }
  h["@function.macro"] = { fg = p.tertiary_light }
  h["@keyword"] = merge({ fg = p.syntax.keyword }, opts.styles.keywords)
  h["@keyword.conditional"] = { fg = p.syntax.keyword }
  h["@keyword.exception"] = { fg = p.error }
  h["@keyword.function"] = { fg = p.syntax.keyword }
  h["@keyword.import"] = { fg = p.syntax.keyword }
  h["@keyword.operator"] = { fg = p.syntax.keyword }
  h["@keyword.repeat"] = { fg = p.syntax.keyword }
  h["@label"] = { fg = p.tertiary_light }
  h["@markup.heading"] = { fg = p.primary, bold = true }
  h["@markup.italic"] = { italic = true }
  h["@markup.link"] = { fg = p.primary, underline = true }
  h["@markup.link.label"] = { fg = p.secondary }
  h["@markup.link.url"] = { fg = p.primary, underline = true }
  h["@markup.list"] = { fg = p.tertiary }
  h["@markup.raw"] = { fg = p.secondary }
  h["@markup.strikethrough"] = { strikethrough = true }
  h["@markup.strong"] = { bold = true }
  h["@module"] = { fg = p.tertiary_light }
  h["@number"] = { fg = p.syntax.number }
  h["@number.float"] = { fg = p.syntax.number }
  h["@operator"] = { fg = p.syntax.operator }
  h["@property"] = { fg = p.syntax.property }
  h["@punctuation.bracket"] = { fg = p.primary_light }
  h["@punctuation.delimiter"] = { fg = p.syntax.punctuation }
  h["@punctuation.special"] = { fg = p.tertiary_light }
  h["@string"] = { fg = p.syntax.string }
  h["@string.documentation"] = { fg = p.secondary_light }
  h["@string.escape"] = { fg = p.syntax.escape }
  h["@string.regexp"] = { fg = p.tertiary_light }
  h["@string.special"] = { fg = p.primary_light }
  h["@tag"] = { fg = p.syntax.tag }
  h["@tag.attribute"] = { fg = p.secondary_light }
  h["@tag.delimiter"] = { fg = p.fg_dim }
  h["@type"] = { fg = p.syntax.type }
  h["@type.builtin"] = { fg = p.secondary_light }
  h["@variable"] = merge({ fg = p.syntax.variable }, opts.styles.variables)
  h["@variable.builtin"] = { fg = p.primary_light }
  h["@variable.member"] = { fg = p.syntax.property }
  h["@variable.parameter"] = { fg = p.tertiary_light }
end

local function add_lsp(h, p)
  h["@lsp.type.class"] = { link = "@type" }
  h["@lsp.type.comment"] = { link = "@comment" }
  h["@lsp.type.decorator"] = { link = "@function" }
  h["@lsp.type.enum"] = { link = "@type" }
  h["@lsp.type.enumMember"] = { link = "@constant" }
  h["@lsp.type.function"] = { link = "@function" }
  h["@lsp.type.interface"] = { link = "@type" }
  h["@lsp.type.keyword"] = { link = "@keyword" }
  h["@lsp.type.macro"] = { link = "@function.macro" }
  h["@lsp.type.method"] = { link = "@function" }
  h["@lsp.type.namespace"] = { link = "@module" }
  h["@lsp.type.number"] = { link = "@number" }
  h["@lsp.type.operator"] = { link = "@operator" }
  h["@lsp.type.parameter"] = { link = "@variable.parameter" }
  h["@lsp.type.property"] = { link = "@property" }
  h["@lsp.type.string"] = { link = "@string" }
  h["@lsp.type.struct"] = { link = "@type" }
  h["@lsp.type.type"] = { link = "@type" }
  h["@lsp.type.typeParameter"] = { link = "@type" }
  h["@lsp.type.variable"] = { link = "@variable" }
  h["@lsp.typemod.function.defaultLibrary"] = { fg = p.primary_light }
  h["@lsp.typemod.method.defaultLibrary"] = { fg = p.primary_light }
end

local function add_plugins(h, p, opts)
  h.TelescopeBorder = { fg = p.border, bg = p.bg_float }
  h.TelescopeNormal = { fg = p.fg, bg = p.bg_float }
  h.TelescopePromptBorder = { fg = p.primary, bg = p.bg_float }
  h.TelescopePromptNormal = { fg = p.fg, bg = p.bg_float }
  h.TelescopePromptPrefix = { fg = p.primary }
  h.TelescopeSelection = { fg = p.fg, bg = p.selection }
  h.TelescopeSelectionCaret = { fg = p.primary, bg = p.selection }
  h.TelescopeTitle = { fg = p.primary, bold = true }
  h.TelescopeMatching = { fg = p.primary_light, bold = true }

  h.WhichKey = { fg = p.primary }
  h.WhichKeyDesc = { fg = p.fg }
  h.WhichKeyGroup = { fg = p.secondary }
  h.WhichKeySeparator = { fg = p.fg_muted }
  h.WhichKeyValue = { fg = p.fg_dim }

  h.CmpItemAbbr = { fg = p.fg }
  h.CmpItemAbbrDeprecated = { fg = p.fg_muted, strikethrough = true }
  h.CmpItemAbbrMatch = { fg = p.primary, bold = true }
  h.CmpItemAbbrMatchFuzzy = { fg = p.primary_light, bold = true }
  h.CmpItemKind = { fg = p.secondary }
  h.CmpItemMenu = { fg = p.fg_dim }

  h.BlinkCmpMenu = { fg = p.fg, bg = p.bg_float }
  h.BlinkCmpMenuBorder = { fg = p.border, bg = p.bg_float }
  h.BlinkCmpMenuSelection = { fg = p.fg, bg = p.selection }
  h.BlinkCmpLabelMatch = { fg = p.primary, bold = true }
  h.BlinkCmpKind = { fg = p.secondary }
  h.BlinkCmpDoc = { fg = p.fg, bg = p.bg_float }
  h.BlinkCmpDocBorder = { fg = p.border, bg = p.bg_float }
  h.BlinkCmpSignatureHelp = { fg = p.fg, bg = p.bg_float }
  h.BlinkCmpSignatureHelpBorder = { fg = p.border, bg = p.bg_float }

  h.GitSignsAdd = { fg = p.secondary }
  h.GitSignsChange = { fg = p.primary }
  h.GitSignsDelete = { fg = p.error }
  h.GitSignsCurrentLineBlame = { fg = p.fg_muted }

  h.NeoTreeNormal = { fg = p.fg, bg = bg(p.bg, opts) }
  h.NeoTreeNormalNC = { fg = p.fg_dim, bg = bg(p.bg, opts) }
  h.NeoTreeDirectoryIcon = { fg = p.primary }
  h.NeoTreeDirectoryName = { fg = p.primary_light }
  h.NeoTreeFileName = { fg = p.fg }
  h.NeoTreeFileNameOpened = { fg = p.secondary }
  h.NeoTreeGitAdded = { fg = p.secondary }
  h.NeoTreeGitConflict = { fg = p.error_light }
  h.NeoTreeGitDeleted = { fg = p.error }
  h.NeoTreeGitIgnored = { fg = p.fg_muted }
  h.NeoTreeGitModified = { fg = p.primary }
  h.NeoTreeGitUnstaged = { fg = p.tertiary }
  h.NeoTreeGitUntracked = { fg = p.secondary_light }
  h.NeoTreeIndentMarker = { fg = p.border }
  h.NeoTreeRootName = { fg = p.primary, bold = true }

  h.SnacksDashboardHeader = { fg = p.primary }
  h.SnacksDashboardDesc = { fg = p.fg }
  h.SnacksDashboardIcon = { fg = p.secondary }
  h.SnacksDashboardKey = { fg = p.tertiary }
  h.SnacksDashboardFooter = { fg = p.fg_dim }
  h.SnacksPicker = { fg = p.fg, bg = p.bg_float }
  h.SnacksPickerBorder = { fg = p.border, bg = p.bg_float }
  h.SnacksPickerMatch = { fg = p.primary, bold = true }
  h.SnacksPickerSelected = { fg = p.primary_light }

  h.LazyNormal = { fg = p.fg, bg = p.bg_float }
  h.LazyButton = { fg = p.fg, bg = p.bg_highlight }
  h.LazyButtonActive = { fg = p.on_primary, bg = p.primary, bold = true }
  h.LazyCommit = { fg = p.secondary }
  h.LazyH1 = { fg = p.on_primary, bg = p.primary, bold = true }
  h.LazyH2 = { fg = p.primary, bold = true }
  h.LazyProgressDone = { fg = p.primary }
  h.LazyProgressTodo = { fg = p.border }

  h.MasonHeader = { fg = p.on_primary, bg = p.primary, bold = true }
  h.MasonHeaderSecondary = { fg = p.on_secondary, bg = p.secondary, bold = true }
  h.MasonHighlight = { fg = p.primary }
  h.MasonHighlightBlock = { fg = p.on_primary, bg = p.primary }
  h.MasonHighlightBlockBold = { fg = p.on_primary, bg = p.primary, bold = true }
  h.MasonMuted = { fg = p.fg_muted }
  h.MasonMutedBlock = { fg = p.fg_dim, bg = p.bg_highlight }

  h.MiniIndentscopeSymbol = { fg = p.primary }
  h.MiniStarterCurrent = { nocombine = true }
  h.MiniStarterFooter = { fg = p.fg_dim }
  h.MiniStarterHeader = { fg = p.primary }
  h.MiniStarterInactive = { fg = p.fg_muted }
  h.MiniStarterItem = { fg = p.fg }
  h.MiniStarterItemBullet = { fg = p.secondary }
  h.MiniStarterItemPrefix = { fg = p.tertiary }
  h.MiniStarterQuery = { fg = p.primary }
  h.MiniStarterSection = { fg = p.secondary, bold = true }

  h.NotifyERRORBorder = { fg = p.error }
  h.NotifyERRORIcon = { fg = p.error }
  h.NotifyERRORTitle = { fg = p.error }
  h.NotifyWARNBorder = { fg = p.tertiary }
  h.NotifyWARNIcon = { fg = p.tertiary }
  h.NotifyWARNTitle = { fg = p.tertiary }
  h.NotifyINFOBorder = { fg = p.primary }
  h.NotifyINFOIcon = { fg = p.primary }
  h.NotifyINFOTitle = { fg = p.primary }
  h.NotifyDEBUGBorder = { fg = p.fg_muted }
  h.NotifyDEBUGIcon = { fg = p.fg_muted }
  h.NotifyDEBUGTitle = { fg = p.fg_muted }
  h.NotifyTRACEBorder = { fg = p.secondary }
  h.NotifyTRACEIcon = { fg = p.secondary }
  h.NotifyTRACETitle = { fg = p.secondary }

  h.NoiceCmdlinePopup = { fg = p.fg, bg = p.bg_float }
  h.NoiceCmdlinePopupBorder = { fg = p.primary, bg = p.bg_float }
  h.NoiceCmdlineIcon = { fg = p.primary }
  h.NoiceConfirm = { fg = p.fg, bg = p.bg_float }
  h.NoiceConfirmBorder = { fg = p.border, bg = p.bg_float }
end

function M.groups(p, opts)
  opts = vim.tbl_deep_extend("force", { styles = {} }, opts or {})
  opts.styles.comments = opts.styles.comments or {}
  opts.styles.keywords = opts.styles.keywords or {}
  opts.styles.functions = opts.styles.functions or {}
  opts.styles.variables = opts.styles.variables or {}

  local normal_bg = bg(p.bg, opts)
  local float_bg = bg(p.bg_float, opts)
  local h = {
    Normal = { fg = p.fg, bg = normal_bg },
    NormalNC = { fg = opts.dim_inactive and p.fg_dim or p.fg, bg = normal_bg },
    NormalFloat = { fg = p.fg, bg = float_bg },
    FloatBorder = { fg = p.border, bg = float_bg },
    FloatTitle = { fg = p.primary, bg = float_bg, bold = true },
    ColorColumn = { bg = p.bg_alt },
    Conceal = { fg = p.fg_dim },
    Cursor = { fg = p.bg, bg = p.fg },
    CursorColumn = { bg = p.cursor_line },
    CursorLine = { bg = p.cursor_line },
    CursorLineNr = { fg = p.primary, bold = true },
    Directory = { fg = p.primary },
    EndOfBuffer = { fg = p.bg },
    ErrorMsg = { fg = p.error, bold = true },
    FoldColumn = { fg = p.fg_dim, bg = normal_bg },
    Folded = { fg = p.fg_dim, bg = p.bg_highlight },
    IncSearch = { fg = p.on_secondary, bg = p.secondary },
    LineNr = { fg = p.fg_muted },
    MatchParen = { fg = p.tertiary_light, bg = p.match, bold = true },
    ModeMsg = { fg = p.primary, bold = true },
    MoreMsg = { fg = p.primary },
    NonText = { fg = p.fg_muted },
    Pmenu = { fg = p.fg, bg = p.bg_float },
    PmenuSbar = { bg = p.bg_highlight },
    PmenuSel = { fg = p.on_primary, bg = p.primary },
    PmenuThumb = { bg = p.border },
    Question = { fg = p.secondary },
    QuickFixLine = { bg = p.selection, bold = true },
    Search = { fg = p.on_secondary, bg = p.search },
    SignColumn = { fg = p.fg_dim, bg = normal_bg },
    SpecialKey = { fg = p.fg_muted },
    SpellBad = { sp = p.error, undercurl = true },
    SpellCap = { sp = p.primary, undercurl = true },
    SpellLocal = { sp = p.secondary, undercurl = true },
    SpellRare = { sp = p.tertiary, undercurl = true },
    StatusLine = { fg = p.fg, bg = p.bg_highlight },
    StatusLineNC = { fg = p.fg_dim, bg = p.bg_alt },
    Substitute = { fg = p.on_tertiary, bg = p.tertiary },
    TabLine = { fg = p.fg_dim, bg = p.bg_alt },
    TabLineFill = { bg = p.bg_dark },
    TabLineSel = { fg = p.primary, bg = p.bg_highlight, bold = true },
    TermCursor = { fg = p.bg, bg = p.fg },
    Title = { fg = p.primary, bold = true },
    VertSplit = { fg = p.border },
    Visual = { bg = p.visual },
    VisualNOS = { bg = p.visual },
    WarningMsg = { fg = p.tertiary },
    Whitespace = { fg = p.fg_muted },
    WildMenu = { fg = p.on_primary, bg = p.primary },
    WinBar = { fg = p.fg, bg = normal_bg },
    WinBarNC = { fg = p.fg_dim, bg = normal_bg },
    WinSeparator = { fg = p.border },

    Boolean = { fg = p.syntax.boolean },
    Character = { fg = p.syntax.string },
    Comment = merge({ fg = p.syntax.comment }, opts.styles.comments),
    Conditional = merge({ fg = p.syntax.keyword }, opts.styles.keywords),
    Constant = { fg = p.syntax.constant },
    Debug = { fg = p.tertiary },
    Define = { fg = p.syntax.keyword },
    Delimiter = { fg = p.syntax.punctuation },
    Error = { fg = p.error },
    Exception = { fg = p.error },
    Float = { fg = p.syntax.number },
    Function = merge({ fg = p.syntax.func }, opts.styles.functions),
    Identifier = merge({ fg = p.syntax.variable }, opts.styles.variables),
    Include = { fg = p.syntax.keyword },
    Keyword = merge({ fg = p.syntax.keyword }, opts.styles.keywords),
    Label = { fg = p.tertiary },
    Macro = { fg = p.tertiary_light },
    Number = { fg = p.syntax.number },
    Operator = { fg = p.syntax.operator },
    PreCondit = { fg = p.syntax.keyword },
    PreProc = { fg = p.syntax.keyword },
    Repeat = merge({ fg = p.syntax.keyword }, opts.styles.keywords),
    Special = { fg = p.primary_light },
    SpecialChar = { fg = p.secondary_light },
    SpecialComment = { fg = p.fg_dim },
    Statement = merge({ fg = p.syntax.keyword }, opts.styles.keywords),
    StorageClass = { fg = p.tertiary_light },
    String = { fg = p.syntax.string },
    Structure = { fg = p.syntax.type },
    Tag = { fg = p.syntax.tag },
    Todo = { fg = p.on_primary, bg = p.primary, bold = true },
    Type = { fg = p.syntax.type },
    Typedef = { fg = p.syntax.type },
    Underlined = { fg = p.primary, underline = true },

    DiffAdd = { bg = p.diff_add },
    DiffChange = { bg = p.diff_change },
    DiffDelete = { fg = p.error, bg = p.diff_delete },
    DiffText = { bg = p.diff_text },
    Added = { fg = p.secondary },
    Changed = { fg = p.primary },
    Removed = { fg = p.error },

    DiagnosticError = { fg = p.error },
    DiagnosticWarn = { fg = p.tertiary },
    DiagnosticInfo = { fg = p.primary },
    DiagnosticHint = { fg = p.secondary_light },
    DiagnosticOk = { fg = p.secondary },
    DiagnosticVirtualTextError = { fg = p.error, bg = palette.mix(p.bg, p.error, 0.12) },
    DiagnosticVirtualTextWarn = { fg = p.tertiary, bg = palette.mix(p.bg, p.tertiary, 0.12) },
    DiagnosticVirtualTextInfo = { fg = p.primary, bg = palette.mix(p.bg, p.primary, 0.12) },
    DiagnosticVirtualTextHint = { fg = p.secondary_light, bg = palette.mix(p.bg, p.secondary, 0.12) },
    DiagnosticVirtualTextOk = { fg = p.secondary, bg = palette.mix(p.bg, p.secondary, 0.12) },
    DiagnosticUnderlineError = { sp = p.error, undercurl = true },
    DiagnosticUnderlineWarn = { sp = p.tertiary, undercurl = true },
    DiagnosticUnderlineInfo = { sp = p.primary, undercurl = true },
    DiagnosticUnderlineHint = { sp = p.secondary_light, undercurl = true },
    DiagnosticUnderlineOk = { sp = p.secondary, undercurl = true },

    LspCodeLens = { fg = p.fg_muted },
    LspCodeLensSeparator = { fg = p.fg_muted },
    LspInlayHint = { fg = p.fg_muted, bg = p.bg_alt },
    LspReferenceRead = { bg = p.selection },
    LspReferenceText = { bg = p.selection },
    LspReferenceWrite = { bg = p.match },
  }

  add_treesitter(h, p, opts)
  add_lsp(h, p)
  add_plugins(h, p, opts)

  return h
end

function M.apply(p, opts)
  for group, spec in pairs(M.groups(p, opts)) do
    vim.api.nvim_set_hl(0, group, spec)
  end
end

return M
